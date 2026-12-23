# macOS Open & Save Dialog Folder Isolation Notes

A practical reference on why macOS's built-in `NSNavLastRootDirectory` (per-application last-folder memory) breaks down in modern multi-tab browser and multi-chat workflows, and how native macOS Accessibility-based folder memory works without browser extensions or Screen Recording permission.

## The Core Limitation in Standard macOS File Panels

By default, macOS stores a single last-visited directory per bundle identifier (`NSNavLastRootDirectory`). That assumption worked when one application equaled one project, but breaks in three daily scenarios:

1. **Multi-tab browsers** (Chrome, Arc, Safari, Brave, Edge, Firefox, Zen): Uploading a GitHub release asset and attaching an invoice PDF in a billing portal share the exact same browser bundle ID, so every switch drops `NSOpenPanel` / `NSSavePanel` into the wrong folder.
2. **Multi-contact / multi-channel messaging apps** (Slack, Discord, Telegram, Lark/Feishu, WeChat, WeCom): Sending files across different client channels risks exposing unrelated folders during screen shares or attaching the wrong draft.
3. **Combined Open and Save memory**: Uploading source files from `~/Assets/Raw` and exporting deliverables to `~/Assets/Exports` on the same site constantly overwrites the other path.

## Architecture of a Non-Intrusive Native Fix

[PathCue](https://pathcue.app/) addresses this on macOS 14+ (Universal `arm64` + `x86_64`, `4.23 MB` pure Swift 6.2) using four design principles:

- **Context granularity**: Resolves browser domain + optional URL path prefix (without installing browser extensions), chat window/contact title, and editor window title.
- **Open vs. Save separation**: Maintains independent path memory for `NSOpenPanel` (upload/read) and `NSSavePanel` (download/export).
- **Zero-interference UX**: Docks a slim 40px non-activating frosted bar above standard file dialogs, preserves pre-filled `Save As` filenames when switching directories, yields immediately when typing, skips private/incognito browser windows automatically, and offers one-click Undo plus `⌥⌘1–3` shortcuts.
- **Local-first storage**: Stores rules strictly in `~/Library/Application Support/PathCue/memory.sqlite` with JSON export and zero client-side telemetry.

## Quick Verification & Release Details

- Requirements: macOS 14.0+ (Apple Silicon & Intel), Accessibility permission only (no Screen Recording permission).
- Trial & licensing: 14-day full-feature free trial (no credit card), followed by a one-time personal license ($9.90 early-bird, up to 3 Macs, offline activation).
- Website & direct download: [https://pathcue.app/](https://pathcue.app/)
- Release notes & Universal DMG SHA-256 verification: [PathCue Changelog](https://pathcue.app/changelog/)
