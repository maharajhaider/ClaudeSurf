# ClaudeSurf

A Safari extension that opens Claude AI as a sidebar window alongside your browser when you are not in fullscreen

## What it does

Click the ClaudeSurf icon in your Safari toolbar to open a Claude window snapped to the right edge of your browser. Click again to focus or close it.

## Setup

1. Open `ClaudeSurf.xcodeproj` in Xcode
2. Set your signing team for both the `ClaudeSurf` and `ClaudeSurf Extension` targets
3. Press `Cmd+R` to build and run the helper app
4. In Safari, go to **Settings → Developer** and check **Allow unsigned extensions**
5. Go to **Settings → Developer → Add Temporary Extension** and select the `ClaudeSurf Extension/Resources` folder
6. The ClaudeSurf icon will appear in your Safari toolbar

## Requirements

- macOS 14+
- Xcode 15+
- Safari 17+
