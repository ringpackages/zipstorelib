---
title: Getting started
lead: Install the package and create and read a ZIP file.
---

## Install

Install the package with **RingPM**, the Ring package manager, in one step:

```bash
ringpm install zipstorelib from ringpackages
```

## Screen shot

![Screen Shot 1](img/zipstorelib_shot1.png)

## Quick start

## Create a ZIP File

```ring
load "zipstorelib.ring"

oZip = new ZipWriter
oZip.addData("hello.txt", "Hello World!")
oZip.addData("docs/readme.txt", "Welcome to my project!")
oZip.addFile("images/logo.png", "logo.png")
oZip.save("output.zip")
```

## Read a ZIP File

```ring
load "zipstorelib.ring"

oReader = new ZipReader
if oReader.open("output.zip")
	? oReader.content("hello.txt")      # Output: Hello World!
	oReader.extractAll("extracted")
	oReader.close()
ok
```

## Quick Functions

```ring
load "zipstorelib.ring"

# Create from data
quickZipData("data.zip", [
	["file1.txt", "Content 1"],
	["file2.txt", "Content 2"]
])

# Create from files on disk
quickZip("files.zip", ["doc1.txt", "doc2.txt"])

# Create from folder
quickZipFolder("project.zip", "myproject")

# Extract all
quickUnzip("archive.zip", "output")
```

