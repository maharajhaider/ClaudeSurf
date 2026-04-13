const CLAUDE_URL = "https://claude.ai";
const SIDEBAR_WIDTH = 430;

let sidebarWindowId = null;

browser.action.onClicked.addListener(async () => {
  // If sidebar window exists, toggle focus or close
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
      // Window was closed externally
      sidebarWindowId = null;
    }
  }

  // Position sidebar flush against the right edge of the current window
  const currentWin = await browser.windows.getCurrent();
  const left = currentWin.left + currentWin.width - SIDEBAR_WIDTH;
  const top = currentWin.top;
  const height = currentWin.height;

  const sidebar = await browser.windows.create({
    url: CLAUDE_URL,
    type: "popup",
    width: SIDEBAR_WIDTH,
    height: height,
    left: left,
    top: top,
  });

  sidebarWindowId = sidebar.id;
});

// Reset tracking when the sidebar is closed by the user
browser.windows.onRemoved.addListener((windowId) => {
  if (windowId === sidebarWindowId) {
    sidebarWindowId = null;
  }
});
