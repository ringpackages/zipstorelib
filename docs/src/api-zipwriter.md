---
title: ZipWriter
lead: Create ZIP archives from data, files and folders.
---

## ZipWriter Class

Create ZIP archives. Entries are kept in memory until you call `build()` or `save()`.

### Adding Entries

ZIP paths use forward slashes; backslashes are converted automatically.

| Method | Description |
|--------|-------------|
| `addData(cZipPath, cContent)` | Add in-memory data |
| `addDataWithComment(cZipPath, cContent, cEntryComment)` | Add in-memory data with an entry comment |
| `addFile(cZipPath, cLocalPath)` | Add a file from disk (prints a warning and skips it if not found) |
| `addFileWithComment(cZipPath, cLocalPath, cEntryComment)` | Add a file from disk with an entry comment |
| `addFolder(cFolderPath, cZipPrefix)` | Add all files in a folder recursively, under `cZipPrefix` (use `""` for the archive root) |
| `addEmptyFolder(cZipPath)` | Add an empty folder entry (a trailing `/` is added if missing) |
| `setComment(cText)` | Set the archive comment |

### Output and State

| Method | Description |
|--------|-------------|
| `build()` | Return the ZIP archive as a string |
| `save(cFileName)` | Write the ZIP archive to disk; returns true if the file exists |
| `count()` | Return the number of entries |
| `fileList()` | Return the ZIP paths of the entries |
| `clear()` | Remove all entries and the archive comment |

The adding methods, `setComment()` and `clear()` return `self`, so they can be chained:

```ring
oZip = new ZipWriter
oZip.setComment("My Archive").addData("a.txt", "A").addData("b.txt", "B").save("ab.zip")
```

All entries get the date and time of the `build()`/`save()` call.


