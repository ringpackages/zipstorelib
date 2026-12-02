---
title: ZipReader and ZipInfo
lead: Open, list, read and extract archives, and inspect, verify and compare them.
---

## ZipReader Class

Read, inspect, and extract ZIP archives. The whole archive is loaded into memory.

### Open / Close

| Method | Description |
|--------|-------------|
| `open(cFileName)` | Open a ZIP file from disk; returns true on success (prints an error otherwise) |
| `openData(cZipData)` | Open a ZIP archive from a string; returns true on success |
| `close()` | Close the archive and free its data |
| `isOpen()` | Check if an archive is open |

### Query Contents

| Method | Description |
|--------|-------------|
| `count()` | Number of entries |
| `fileList()` | List of ZIP paths |
| `comment()` | Archive comment |
| `exists(cZipPath)` | Check if an entry exists |
| `indexOf(cZipPath)` | Index of an entry, 1-based (0 if not found) |
| `entry(cZipPath)` | Entry information (see below); `[]` if not found |
| `entryAt(nIndex)` | Entry information by index; `[]` if out of range |
| `printContents()` | Print a table of the entries |

### Entry Information

`entry()` and `entryAt()` return a list with these keys:

| Key | Description |
|-----|-------------|
| `:zipPath` | Path inside the archive (folders end with `/`) |
| `:method` | Compression method (`ZIP_METHOD_STORED` or `ZIP_METHOD_DEFLATE`) |
| `:crc32` | CRC32 checksum |
| `:compSize` | Size inside the archive in bytes |
| `:size` | Original size in bytes |
| `:dosTime`, `:dosDate` | Date and time in DOS format |
| `:dateTime` | Date and time as `YYYY-MM-DD HH:MM:SS` |
| `:localOffset` | Offset of the local file header |
| `:comment` | Entry comment |

### Read and Extract

| Method | Description |
|--------|-------------|
| `content(cZipPath)` | Return the content of an entry as a string |
| `contentAt(nIndex)` | Return the content of an entry by index |
| `extractFile(cZipPath, cDestPath)` | Extract one entry to a file (parent folders are created); returns true on success |
| `extractAll(cDestFolder)` | Extract all entries to a folder; returns true if every entry was extracted |
| `verify()` | Return true if every entry can be read and its CRC32 matches |
| `verifyAt(nIndex)` | Same as `verify()` for one entry |

`content()` and `contentAt()` return `NULL` (an empty string) when the entry is not found or cannot be read, which is the same value as an empty file. Use `exists()` and `verifyAt()` when you need to tell them apart.

Every entry that is read is checked against its size and CRC32; a mismatch prints an error. `extractAll()` skips entries with absolute paths or `..` segments (and returns false), so an archive cannot write outside the destination folder.

Entries compressed by other tools (DEFLATE) are listed with their information, but their content cannot be read: reading them prints an error.


## ZipInfo Class

Print reports about ZIP files. Each method returns false if a file cannot be opened.

| Method | Description |
|--------|-------------|
| `inspect(cFileName)` | Print the entry count, archive comment and contents table |
| `verify(cFileName)` | Print `OK` or `FAILED` for each entry; returns true if all entries pass |
| `compare(cFileName1, cFileName2)` | Print the entries found in only one archive, and the entries whose CRC32 or size differ |


