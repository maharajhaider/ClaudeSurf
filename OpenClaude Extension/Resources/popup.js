const CLAUDE_URL = "https://claude.ai";

document.getElementById("openTab").addEventListener("click", () => {
  browser.tabs.create({ url: CLAUDE_URL });
  window.close();
});

document.getElementById("openWindow").addEventListener("click", () => {
  browser.windows.create({ url: CLAUDE_URL });
  window.close();
});
