/* MadCatEQ para Android: navigator.hid (WebHID) sobre a ponte USB do app (objeto MCAndroid, em Kotlin).
   O app injeta este script no início do <head> do index.html; ele se remove do DOM ao rodar, para não ir junto
   no "Baixar HTML do fone" (window.MC_SRC). Cobre o que o MadCatEQ usa do WebHID: requestDevice, getDevices,
   eventos connect/disconnect, open/close, sendReport, inputreport, productName e collections (do descritor HID);
   sendFeatureReport/receiveFeatureReport também, por completude. */
(function () {
  'use strict';
  var me = document.currentScript; if (me) me.remove();
  if (navigator.hid || !window.MCAndroid) return;
  var A = window.MCAndroid;
  document.documentElement.classList.add('apk');   // layout próprio do app (CSS html.apk no index.html)

  // ---------- utilidades ----------
  function hex(u8) { var s = ''; for (var i = 0; i < u8.length; i++) s += (u8[i] < 16 ? '0' : '') + u8[i].toString(16); return s; }
  function unhex(s) { var n = s.length >> 1, u = new Uint8Array(n); for (var i = 0; i < n; i++) u[i] = parseInt(s.substr(2 * i, 2), 16); return u; }
  function u8(d) {
    if (d instanceof Uint8Array) return d;
    if (ArrayBuffer.isView(d)) return new Uint8Array(d.buffer, d.byteOffset, d.byteLength);
    if (d instanceof ArrayBuffer) return new Uint8Array(d);
    throw new TypeError('dados devem ser BufferSource');
  }
  function err(name, msg) { try { return new DOMException(msg, name); } catch (e) { var x = new Error(msg); x.name = name; return x; } }

  // chamadas assíncronas: o Kotlin responde em __mcHid.cb(id, erro, carga)
  var seq = 0, cbs = {};
  function call(fn, args) {
    return new Promise(function (ok, no) {
      var id = ++seq; cbs[id] = { ok: ok, no: no };
      try { A[fn].apply(A, args.concat([id])); } catch (e) { delete cbs[id]; no(e); }
    });
  }

  // ---------- descritor de relatórios HID -> collections no formato do WebHID ----------
  // Só o necessário: Usage Page/Usage, Report ID/Size/Count, Push/Pop, Collection/End Collection e os itens
  // Input/Output/Feature. Os relatórios de coleções aninhadas vão para a coleção de topo (o app procura lá).
  function parseDesc(b) {
    var cols = [], top = null, depth = 0, g = { up: 0, rid: 0, size: 0, count: 0 }, stack = [], usages = [];
    var len = {}, ids = false;   // len['o:4b'] = bits do relatório de saída 0x4B
    function val(o, n, signed) { var v = 0; for (var k = 0; k < n; k++) v |= b[o + k] << (8 * k); if (n === 4) v >>>= 0; if (signed && n && n < 4 && v & (1 << (8 * n - 1))) v -= 1 << (8 * n); return v; }
    function addRep(kind, flags) {
      var key = kind[0] + ':' + g.rid.toString(16);
      len[key] = (len[key] || 0) + g.size * g.count;
      if (!top) return;
      var list = top[kind + 'Reports'], r = null;
      for (var k = 0; k < list.length; k++) if (list[k].reportId === g.rid) r = list[k];
      if (!r) { r = { reportId: g.rid, items: [] }; list.push(r); }
      r.items.push({ reportSize: g.size, reportCount: g.count, isConstant: !!(flags & 1), isArray: !(flags & 2), isAbsolute: !(flags & 4),
        usages: usages.slice(), usagePage: g.up });
    }
    for (var i = 0; i < b.length;) {
      var p = b[i];
      if (p === 0xFE) { i += 3 + (b[i + 1] || 0); continue; }   // item longo: ignorado
      var n = [0, 1, 2, 4][p & 3], type = (p >> 2) & 3, tag = p >> 4, v = val(i + 1, n);
      i += 1 + n;
      if (type === 0) {          // Main
        if (tag === 0xA) {       // Collection
          if (depth === 0) { top = { usagePage: g.up, usage: (usages[0] || 0) & 0xFFFF, type: v, children: [], inputReports: [], outputReports: [], featureReports: [] }; cols.push(top); }
          depth++;
        } else if (tag === 0xC) { if (depth > 0) depth--; }
        else if (tag === 8) addRep('input', v);
        else if (tag === 9) addRep('output', v);
        else if (tag === 0xB) addRep('feature', v);
        usages = [];
      } else if (type === 1) {   // Global
        if (tag === 0) g.up = v;
        else if (tag === 7) g.size = v;
        else if (tag === 8) { g.rid = v; ids = true; }
        else if (tag === 9) g.count = v;
        else if (tag === 0xA) stack.push({ up: g.up, rid: g.rid, size: g.size, count: g.count });
        else if (tag === 0xB && stack.length) g = stack.pop();
      } else if (type === 2) {   // Local
        if (tag === 0) usages.push(n === 4 ? v : (g.up << 16 | v) >>> 0);
      }
    }
    return { collections: cols, ids: ids, bytes: function (kind, rid) { return Math.ceil((len[kind + ':' + rid.toString(16)] || 0) / 8); } };
  }

  // ---------- HIDDevice ----------
  var devs = new Map();   // id ("/dev/bus/usb/001/005#2") -> MCHIDDevice; o mesmo objeto enquanto a DAC estiver ligada
  class MCHIDDevice extends EventTarget {
    constructor(info) {
      super();
      this._id = info.id; this._d = parseDesc(unhex(info.desc || '')); this._opened = false;
      this.vendorId = info.vendorId; this.productId = info.productId; this.productName = info.productName || '';
      this.collections = this._d.collections;
      this.oninputreport = null;
    }
    get opened() { return this._opened; }
    open() {
      if (this._opened) return Promise.reject(err('InvalidStateError', 'já aberto'));
      var e = A.hidOpen(this._id);
      if (e) return Promise.reject(err('NotAllowedError', e));
      this._opened = true; return Promise.resolve();
    }
    close() { if (this._opened) { this._opened = false; try { A.hidClose(this._id); } catch (x) {} } return Promise.resolve(); }
    forget() { return this.close(); }
    // buffer na linha: [ID do relatório, se o descritor usa IDs] + dados completados com zeros até o tamanho do relatório
    _frame(kind, rid, data) {
      var x = u8(data), n = Math.max(x.length, this._d.bytes(kind, rid)), pre = this._d.ids ? 1 : 0, o = new Uint8Array(pre + n);
      if (pre) o[0] = rid; o.set(x, pre); return o;
    }
    sendReport(rid, data) {
      if (!this._opened) return Promise.reject(err('InvalidStateError', 'dispositivo fechado'));
      return call('hidSend', [this._id, rid, hex(this._frame('o', rid, data))]).then(function () {});
    }
    sendFeatureReport(rid, data) {
      if (!this._opened) return Promise.reject(err('InvalidStateError', 'dispositivo fechado'));
      return call('hidSendFeature', [this._id, rid, hex(this._frame('f', rid, data))]).then(function () {});
    }
    receiveFeatureReport(rid) {
      if (!this._opened) return Promise.reject(err('InvalidStateError', 'dispositivo fechado'));
      var n = (this._d.ids ? 1 : 0) + this._d.bytes('f', rid);
      return call('hidRecvFeature', [this._id, rid, n]).then(function (h) { var b = unhex(h || ''); return new DataView(b.buffer); });
    }
    _input(b) {
      if (!this._opened || !b.length) return;
      var rid = 0, data = b;
      if (this._d.ids) { rid = b[0]; data = b.slice(1); }
      var e = new Event('inputreport');
      e.device = this; e.reportId = rid; e.data = new DataView(data.buffer, data.byteOffset, data.byteLength);
      this.dispatchEvent(e);
      if (typeof this.oninputreport === 'function') this.oninputreport(e);
    }
  }
  function devOf(info) {
    var d = devs.get(info.id);
    if (!d) { d = new MCHIDDevice(info); devs.set(info.id, d); }
    return d;
  }

  // ---------- navigator.hid ----------
  var hid = new EventTarget();
  hid.onconnect = null; hid.ondisconnect = null;
  function fire(type, d) {
    var e = new Event(type); e.device = d; hid.dispatchEvent(e);
    var h = hid['on' + type]; if (typeof h === 'function') h(e);
  }
  hid.getDevices = function () {
    var L = []; try { L = JSON.parse(A.hidList() || '[]'); } catch (x) {}
    return Promise.resolve(L.map(devOf));
  };
  hid.requestDevice = function (opts) {
    var f = (opts && opts.filters) || [];
    return call('hidChoose', [JSON.stringify(f)]).then(function (s) { var L = []; try { L = JSON.parse(s || '[]'); } catch (x) {} return L.map(devOf); });
  };
  Object.defineProperty(navigator, 'hid', { value: hid, configurable: true });

  // ---------- chamadas do Kotlin ----------
  window.__mcHid = {
    cb: function (id, e, s) { var c = cbs[id]; if (!c) return; delete cbs[id]; if (e) c.no(err('NetworkError', e)); else c.ok(s); },
    input: function (id, h) { var d = devs.get(id); if (d) d._input(unhex(h)); },
    // DAC com permissão ligada (ou permissão concedida agora): avisa as interfaces novas
    attach: function () {
      var L = []; try { L = JSON.parse(A.hidList() || '[]'); } catch (x) {}
      L.forEach(function (i) { if (!devs.has(i.id)) fire('connect', devOf(i)); });
    },
    // DAC desligada (ou reiniciando depois do Salvar): todas as interfaces dela somem
    detach: function (name) {
      devs.forEach(function (d, id) { if (id.indexOf(name + '#') === 0) { devs.delete(id); d._opened = false; fire('disconnect', d); } });
    }
  };
})();
