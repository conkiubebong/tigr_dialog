# File and folder dialogs

The examples use `dialog_win`. On Linux import `dialog_linux` instead, and see [what differs](platforms.md#differences).

| Function | Returns | On cancel |
|---|---|---|
| `open_file(title: str = "Open", filter: list[str] = []) -> str` | the chosen path | `""` |
| `open_files(title: str = "Open", filter: list[str] = []) -> list[str]` | the chosen paths | `[]` |
| `save_file(title: str = "Save", default_ext: str = "", filter: list[str] = []) -> str` | the chosen path | `""` |
| `open_folder(title: str = "Select Folder") -> str` | the chosen folder | `""` |

## Open one file

```tigr
import dialog_win as dialog

def main() -> None:
    path: str = dialog.open_file(title="Open image", filter=["Images", "*.png;*.jpg", "All files", "*.*"])
    if path == "":
        print("cancelled")
    else:
        print("selected: " + path)

main()
```

## Open several files

```tigr
import dialog_win as dialog

def main() -> None:
    paths: list[str] = dialog.open_files(title="Add files")
    for path in paths:
        print(path)
    print(str(len(paths)) + " file(s)")

main()
```

## Save a file

The dialog only returns a path. Writing the file is up to your program.

```tigr
import dialog_win as dialog

def main() -> None:
    path: str = dialog.save_file(title="Save as", default_ext="txt", filter=["Text files", "*.txt"])
    if path != "":
        print("write to: " + path)

main()
```

On Windows, `default_ext` (without the dot) is appended when the user types a name with no extension, and the dialog asks before overwriting an existing file.

## Pick a folder

```tigr
import dialog_win as dialog

def main() -> None:
    folder: str = dialog.open_folder("Choose an output folder")
    if folder != "":
        print("folder: " + folder)

main()
```

On Windows this is the Explorer-style picker (IFileOpenDialog): it has an address bar and a "Folder" field where a full path can be pasted, and it is owned by the program's active window. The old tree-view picker is used only if COM is unavailable.

## Filters

`filter` is a flat list that alternates a display name and a pattern. Separate several patterns of one entry with `;`:

```text
["Images", "*.png;*.jpg", "All files", "*.*"]
```

Filters work on Windows only. The Linux backend accepts the argument and ignores it.
