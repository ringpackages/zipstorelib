# The documentation of ZipStoreLib, made with ringdoc:
#
#     cd docs
#     ringdoc build
#     ringdoc pdf
#     ringdoc check

aDocProject = [
	:name = "ZipStoreLib",
	:tagline = "ZIP archives for Ring",
	:logo = "Z",
	:description = "Create, read, inspect and extract ZIP archives (the Stored method, without compression) in pure Ring",
	:footer = "ZipStoreLib - ZIP archives for Ring, made with ringdoc.",
	:source = "src",
	:output = "site",
	:root = "..",
	:pages = [
		["index","Overview","Start"],
		["getting-started","Getting started","Start"],
		["examples","Usage examples","Start"],
		["samples","Samples","Start"],
		["api-functions","Functions and constants","API reference"],
		["api-zipwriter","ZipWriter","API reference"],
		["api-zipreader","ZipReader and ZipInfo","API reference"]
	]
]
