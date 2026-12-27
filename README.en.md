# FileTimeChange — Batch Windows file timestamps

[简体中文](readme.md)

A small Windows PowerShell utility that sets the creation, last-write, and last-access times of selected files or folders.

## Try a non-destructive practice case first

Create a **new practice file** under a temporary directory you control. Do not select existing documents or a whole disk:

```powershell
$demo = Join-Path $env:TEMP "FileTimeChange-demo.txt"
if (Test-Path $demo) { throw "Choose a different test filename." }
Set-Content -Path $demo -Value "Demo file"
Get-Item $demo | Select-Object Name,CreationTime,LastWriteTime,LastAccessTime
```

Drag that new file onto RunSetFileTime.bat, choose the target time, and run the last inspection line again. The filename and contents should stay unchanged while timestamps change (some file systems may update access time again). If access is denied or parsing fails, check file ownership and the date format for your locale; do not expand permissions or scope to bypass the failure. Only proceed to backed-up files after inspecting the practice result.

## Usage

1. Keep [RunSetFileTime.bat](RunSetFileTime.bat) and [SetFileTime.ps1](SetFileTime.ps1) together.
2. Try it on copies that you own or are authorized to modify. Drag the selected files or folders onto the BAT file.
3. Enter the requested target date and time (for example, `2025-09-15 14:30:00`).
4. Review the terminal output and the generated `SetFileTime.log` beside the script.

## Behavior and precautions

- Handles individual files, multiple argument paths, and recursive folder contents, potentially including hidden items.
- Attempts to set all three filesystem timestamps and logs successes, errors, and invalid paths.
- Input parsing depends on the Windows locale. Edits are not reversible; the log does not retain the original timestamps.
- Do not use it on evidence, audit records, system files, or data you do not own. Back up files and their original timestamps first.

## Files

| File | Purpose |
| --- | --- |
| [RunSetFileTime.bat](RunSetFileTime.bat) | Windows drag-and-drop launcher |
| [SetFileTime.ps1](SetFileTime.ps1) | Date parsing, recursive processing, and logging |

Requirements: Windows with PowerShell and sufficient permissions for the selected files. This documentation is based on source inspection; no files were modified in testing.

## License

No standalone license file is included.
