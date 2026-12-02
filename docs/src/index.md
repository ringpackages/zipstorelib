---
title: Overview
lead: Merge files into ZIP archives without compression, and read and extract them, in pure Ring.
---

## Introduction

ZipStoreLib is a pure Ring library for merging files into ZIP archives without compression, and for reading and extracting them.

Entries are written with the ZIP **Stored** method (method 0): file content is copied into the archive as is. This keeps the library small and fast, and the archives open in every ZIP tool, including Windows Explorer, 7-Zip, macOS Archive Utility, and Microsoft Office (for `.docx`, `.xlsx` and `.pptx` packages).

It requires no external dependencies and works on Windows, Linux, and macOS.

## Features

- Create ZIP archives from in-memory data, files on disk, and whole folders
- Build archives in memory (`build()`) and read archives from memory (`openData()`)
- List archive contents with size, CRC32, date/time and comments
- Read entries as strings or extract them to disk (single file or whole archive)
- CRC32 validation of every entry that is read
- Archive comments and per-entry comments
- Empty folder entries
- Inspect, verify and compare archives with the `ZipInfo` class
- Protection against unsafe paths (`../`, absolute paths) when extracting
- Cross-platform (Windows, Linux, macOS)

## Where to go next

- [Getting started](getting-started.html): install and the first programs.
- [Usage examples](examples.html): archive source code, read a configuration, modify a ZIP, work in memory, verify and compare.
- [Samples](samples.html): the 20 programs of the package.
- API reference: [Functions and constants](api-functions.html), [ZipWriter](api-zipwriter.html), [ZipReader and ZipInfo](api-zipreader.html).

## License

MIT License.
