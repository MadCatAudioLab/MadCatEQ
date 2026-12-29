// avisa ao MadCatEQ que a extensão está instalada (ele deixa de oferecê-la)
document.documentElement.dataset.mcext = chrome.runtime.getManifest().version;
