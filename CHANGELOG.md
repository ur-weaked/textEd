# Changelog

Quick, easy-to-read updates for **textEd**.

## 27.01.02
- Single-tapping text during Select All now opens the floating Copy/Cut/Paste/Cancel menu instead of dismissing; double-tap (or Cancel, Back, blank bottom area, or Select All button) dismisses it
- System "Select all" menu action and Ctrl+A now select the entire document instead of only the active wrapped line
- Added an 8 MB char cap to undo history (keeping at least one entry) and fixed exact UTF-8 byte counts on undo, redo, and Replace All
- Cleaned up unused `LineBuffer.replaceAll` helper and unused `ic_launcher_foreground_sage` color resource

## 27.01.01
- Added seasonal and rare-date greetings (Holidays, New Year from Dec 31 11 PM, Leap Day, Day 0x100) replacing the empty editor placeholder
- Fixed tapping the blank viewport not opening the keyboard on first tap by filling the empty area and settling focus before showing the IME
- Kept Enter as a newline key even when word wrap is off, with a Done-action fallback to insert a line break
- Added a floating pill menu on long-pressing the toolbar Tab button to switch between Tab, 2sp, and 4sp
- Slimmed and muted the bottom status bar (11sp / 13sp line height), fixed line numbers at 12sp, and enlarged File properties text with scrolling
- Fixed Select All highlight staying active after pasting/replacing, exact UTF-8 live byte counts, truncated UTF-8 header detection, Save As folder persistence on rotation, and shared preferences I/O thread across rotation

## 26.12.31g
- Fixed Enter duplicating lines from stale keyboard updates across line switches, kept focus on the new line, and added Enter handling when word wrap is off
- Pasting over a multi-line selection is now one undo step with exact UTF-8 byte tracking
- Moved pinned clipboard storage to its own background-saved file with automatic migration
- Updated Info pop-up text to justified layout with first-line indent
- Disabled the Syntax highlighting toggle in Preferences → Viewport without removing it
- Removed extra bottom nav-bar padding in Preferences sheet, widened File properties counts to Long, and kept Default folder picker position across rotation

## 26.12.31f
- Saving an unchanged file now skips creating a `~` backup and shows a quick notice
- Reduced drag handle size by 15% while keeping a generous touch area
- Polished Save As file browser with 20 dp dialog spacing, removed filter icon, and added a draggable scrollbar
- Updated Preferences sheet with M3 Expressive 2 dp segmented cards, standalone Default save folder card, stronger card contrast, 32×4 dp handle, and 75% max height with scroll
- Clipboard opt-in dialog now uses a Don't show again checkbox, and toggling history in the drawer silences future prompts
- Capped pinned clipboard items at 20 (pin button disables silently when full) and stopped rewriting pinned storage on unpinned copies
- Reworked Info pop-up with monochrome app icon, tight title/version layout, and README summary; updated Clipboard help entry

## 26.12.31e
- Added an in-app Save As file browser with quick-jump paths, text-file filter, Charset and LineBreak pickers, New folder, and overwrite confirmation
- Added a Default save folder setting in Preferences under More settings
- Added a one-time Clipboard opt-in prompt on first copy, cut, or paste when history is off (Turn on saves that snippet immediately)
- Added multi-line teardrop selection handles with edge auto-scroll and floating tap-to-open action menu
- Fixed opening files from History losing permission or failing to resolve local paths
- Fixed edited lines overflowing over the line number gutter

## 26.12.29
- First release of textEd
- Lightweight, fast, private, and completely offline
- Handles very large files smoothly, with a read-only prompt over 200 MB
- Saves a backup copy (`~`) next to your file on every save
- Optional clipboard panel (up to 25 recent items; only pinned items stay saved after closing)
- Supports System, Light, Dark, and Pure black modes, plus Paper, Sepia, and Slate palettes
- Forest Sage default theme and matching launcher icon
- Docked, floating, or hidden editing toolbar
