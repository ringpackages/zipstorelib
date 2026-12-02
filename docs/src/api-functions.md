---
title: Functions and constants
lead: The quick functions, the utility functions and the constants.
---

## Quick Functions

| Function | Description |
|----------|-------------|
| `quickZip(cZipFileName, aSourceFiles)` | Create a ZIP from files on disk; returns true if the file exists. `aSourceFiles` is a file name, a list of file names, or a list of `[zipPath, localPath]` pairs (a file name with an absolute path or `..` is stored by its base name) |
| `quickZipData(cZipFileName, aDataList)` | Create a ZIP from a list of `[zipPath, content]` pairs |
| `quickZipFolder(cZipFileName, cFolderPath)` | Create a ZIP from all files in a folder (recursive); paths are relative to the folder |
| `quickUnzip(cZipFileName, cDestFolder)` | Extract all entries to a folder; returns true if every entry was extracted |

## Utility Functions

| Function | Description |
|----------|-------------|
| `zipCRC32(cData)` | Calculate the CRC32 checksum of a string (returns a number) |
| `zipHex8(nValue)` | Format a 32-bit number as 8 uppercase hex digits (e.g. `414FA339`) |


## Constants

| Constant | Value | Description |
|----------|-------|-------------|
| `ZIP_METHOD_STORED` | 0 | No compression (used for all entries written by ZipStoreLib) |
| `ZIP_METHOD_DEFLATE` | 8 | DEFLATE compression (can appear in archives made by other tools) |

