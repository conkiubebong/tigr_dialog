# Module map

## Capabilities

Distribution `tigr_dialog` exposes two platform imports with identical public APIs.

| Import | Platform | Capabilities |
| --- | --- | --- |
| `dialog_win` | Windows x64 | GetOpenFileNameW, GetSaveFileNameW, IFileOpenDialog (fallback SHBrowseForFolderW), MessageBoxW |
| `dialog_linux` | Linux x64 | zenity (must be installed separately) |

## Public API (both imports)

| Function | Description | Returns |
| --- | --- | --- |
| `open_file(title, filter)` | Pick one file | path str, "" on cancel |
| `open_files(title, filter)` | Pick multiple files | list[str], [] on cancel |
| `save_file(title, default_ext, filter)` | Save-file dialog | path str, "" on cancel |
| `open_folder(title)` | Pick a folder | path str, "" on cancel |
| `message(title, text, level)` | Message box | "ok"/"yes"/"no"/"cancel" |
| `confirm(title, text)` | OK/Cancel dialog | bool |

filter is a flat list alternating display name and glob pattern:
`["Images", "*.png;*.jpg", "All files", "*.*"]`

level for `message()`: "info" (default), "warning", "error", "question"

## Source ownership

Paths are relative to the repository root.

| File | Responsibility |
| --- | --- |
| `dialog_win.tg` | Windows implementation (comdlg32, user32, shell32, ole32) |
| `dialog_linux.tg` | Linux stub via zenity subprocess |
| `dialog/__init__.tg` | Main folder entry; documentation only, re-exports nothing |
| `dialog/docs/` | User documentation |
| `tests/test_dialog.tg` | Struct-layout and auto-close MessageBox tests (Windows) |

## Dependencies

- `dialog_win` requires `tigr_win32` (`win32.text`: wide_block, from_block)
- `dialog_linux` imports `posix_const` from `tigr_posix` (not declared in `update.json`) and calls libc.so.6 directly
