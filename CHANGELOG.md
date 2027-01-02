# Changelog

Quick, easy-to-read updates for **textEd**.

## 27.01.02a
- Replaced the active line highlight with a toggleable **Row underline** option in Preferences → Viewport (on by default), drawing a thinner edge-to-edge line across the line number and active row
- Long-pressing anywhere now selects the word with multi-line handles and opens the action menu; long-pressing already-selected text opens the menu without moving your selection
- Added **Delete** to the selection menu and fixed cutting after Select All

## 27.01.02
- Tapping highlighted text during Select All now opens the action menu; double-tap (or Cancel, Back, blank space, or Select All) dismisses it
- System **Select all** and Ctrl+A now select the entire document
- Improved undo memory usage and live file size accuracy
- General cleanup and optimizations

## 27.01.01
- Added a few special-day surprises on empty pages
- Tapping the blank area now opens the keyboard on the first tap
- Fixed the Enter key turning into a checkmark when word wrap is off
- Long-press the toolbar **Tab** button to switch between Tab, 2 spaces, and 4 spaces
- Refined the bottom status bar, line numbers, and scrollable File properties
- General bug fixes and stability improvements

## 26.12.31g
- Fixed Enter duplicating lines and kept focus on the new line
- Pasting over a selection now counts as a single undo step
- Improved background saving for pinned clipboard items
- Polished the Info pop-up layout and Preferences spacing
- Turned off the Syntax highlighting toggle for now
- Bug fixes for very large file counts and screen rotation

## 26.12.31f
- Skipping backup creation when saving an unchanged file
- Slightly trimmer selection handles
- Polished the Save As browser with cleaner spacing and a draggable scrollbar
- Refreshed the Preferences sheet layout and scrolling
- Improved the Clipboard prompt and added a quiet limit on pinned items
- Reworked the Info pop-up and Clipboard help text

## 26.12.31e
- Added an in-app Save As browser with folder shortcuts, encoding/line-break options, New folder, and overwrite confirmation
- Added a Default save folder setting in Preferences
- Added a one-time Clipboard opt-in prompt when history is off
- Added multi-line selection handles with edge auto-scroll and a floating action menu
- Fixed opening recent files and line overflow over line numbers

## 26.12.29
- First release of textEd
- Lightweight, fast, private, and completely offline
- Handles very large files smoothly, with a read-only prompt over 200 MB
- Saves a backup copy (`~`) next to your file on every save
- Optional clipboard panel with pin support
- System, Light, Dark, and Pure black modes, plus Paper, Sepia, and Slate palettes
- Forest Sage default theme and matching launcher icon
- Docked, floating, or hidden editing toolbar
