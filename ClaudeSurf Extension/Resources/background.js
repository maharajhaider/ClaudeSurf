const CLAUDE_URL = "https://claude.ai";
const SIDEBAR_WIDTH = 430;

let sidebarWindowId = null;

browser.action.onClicked.addListener(async () => {
  if (sidebarWindowId !== null) {
    try {
      const win = await browser.windows.get(sidebarWindowId);
      if (win.focused) {
        await browser.windows.remove(sidebarWindowId);
        sidebarWindowId = null;
      } else {
        await browser.windows.update(sidebarWindowId, { focused: true });
      }
      return;
    } catch {
      sidebarWindowId = null;
    }
  }

  const currentWin = await browser.windows.getCurrent();
  const left = currentWin.left + currentWin.width - SIDEBAR_WIDTH;

  const sidebar = await browser.windows.create({
    url: CLAUDE_URL,
    type: "popup",
  });

  sidebarWindowId = sidebar.id;

  await browser.windows.update(sidebarWindowId, {
    width: SIDEBAR_WIDTH,
    height: 900,
    left: left,
    top: 0,
  });
});

browser.windows.onRemoved.addListener((windowId) => {
  if (windowId === sidebarWindowId) {
    sidebarWindowId = null;
  }
});
