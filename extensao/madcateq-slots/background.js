// MadCatEQ Slots: atalhos globais e janela própria. Quem fala com a DAC é sempre o MadCatEQ aberto.
const URL_APP = 'https://madcataudiolab.github.io/MadCatEQ/';
const COLORS = ['#9466d4', '#2f6fdb', '#2e9d5b', '#d6403a'];   // lilás, azul, verde, vermelho (índice da cor no app)
const T = k => chrome.i18n.getMessage(k);
const appTabs = () => chrome.tabs.query({ url: URL_APP + '*' });
const keep = id => chrome.tabs.update(id, { autoDiscardable: false }).catch(() => {});   // o Chrome não descarrega o app em segundo plano

let clearT = 0;
function show(text, color, title) {
  clearTimeout(clearT);
  chrome.action.setBadgeBackgroundColor({ color });
  chrome.action.setBadgeTextColor({ color: '#ffffff' });
  chrome.action.setBadgeText({ text });
  chrome.action.setTitle({ title: title || T('open') });
  clearT = setTimeout(() => { chrome.action.setBadgeText({ text: '' }); chrome.action.setTitle({ title: T('open') }); }, title ? 5000 : 1500);
}

async function pick(c) {
  const tabs = await appTabs();
  for (const t of tabs) {
    keep(t.id);
    try {
      const [r] = await chrome.scripting.executeScript({
        target: { tabId: t.id }, world: 'MAIN', args: [c],
        // devolve a cor do slot (a JM98 Max tem 3 slots, em amarelo, ciano e rosa); sem MCSlotColor (app antigo), true
        func: c => !!(window.MCWidgetSlot && window.MCWidgetSlot(c)) && ((window.MCSlotColor && window.MCSlotColor(c)) || true)
      });
      if (r && r.result) return show(String(c + 1), typeof r.result === 'string' ? r.result : COLORS[c]);
    } catch (e) {}
  }
  show('!', '#666666', T(tabs.length ? 'nodac' : 'noapp'));
}

async function openApp() {
  const [t] = await appTabs();
  if (t) {
    keep(t.id);
    await chrome.tabs.update(t.id, { active: true });
    await chrome.windows.update(t.windowId, { focused: true });
    return;
  }
  const w = await chrome.windows.create({ url: URL_APP, type: 'popup', width: 1280, height: 860 });
  if (w.tabs && w.tabs[0]) keep(w.tabs[0].id);
}

chrome.commands.onCommand.addListener(cmd => { const m = /^slot-([1-4])$/.exec(cmd); if (m) return pick(m[1] - 1); });
chrome.action.onClicked.addListener(openApp);
