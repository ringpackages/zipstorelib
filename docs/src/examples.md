---
title: Usage examples
lead: Archive source code, read a configuration from a ZIP, modify a ZIP, work in memory, verify and compare archives.
---

## Example 1: Archive Source Code

```ring
load "zipstorelib.ring"

oZip = new ZipWriter
oZip.setComment("Source code backup - v1.0")
oZip.addFolder("src", "myapp/src")
oZip.addFile("myapp/README.md", "README.md")
oZip.save("myapp-v1.0.zip")
```

## Example 2: Read Configuration from a ZIP

```ring
load "zipstorelib.ring"

oReader = new ZipReader
if oReader.open("app-config.zip")
	if oReader.exists("settings.ini")
		? oReader.content("settings.ini")
	ok
	oReader.close()
ok
```

## Example 3: Modify a ZIP (Read and Rewrite)

```ring
load "zipstorelib.ring"

oReader = new ZipReader
oReader.open("original.zip")

oWriter = new ZipWriter
nCount = oReader.count()
for nEntry = 1 to nCount
	cZipPath = oReader.entryAt(nEntry)[:zipPath]
	cContent = oReader.contentAt(nEntry)
	if cZipPath = "config.txt"
		cContent = "updated=true" + nl + cContent
	ok
	oWriter.addData(cZipPath, cContent)
next
oWriter.addData("changelog.txt", "v1.1 - Updated config")
oWriter.save("modified.zip")
oReader.close()
```

## Example 4: In-Memory ZIP (No Disk I/O)

```ring
load "zipstorelib.ring"

oZip = new ZipWriter
oZip.addData("data.json", '{"name": "Ring"}')
cZipData = oZip.build()

oReader = new ZipReader
oReader.openData(cZipData)
? oReader.content("data.json")
oReader.close()
```

## Example 5: Verify and Compare Archives

```ring
load "zipstorelib.ring"

oInfo = new ZipInfo
oInfo.inspect("backup.zip")
if oInfo.verify("backup.zip")
	? "All files verified!"
ok
oInfo.compare("version1.zip", "version2.zip")
```

