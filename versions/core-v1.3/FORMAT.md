# EXSpark Core format 5

The format separates **which program can run** from **which services the current firmware supplies**. A target identifier selects an ABI and payload. The selected program negotiates capabilities at runtime. A future target can use its own identifier and payload without changing the byte order of the directory.

## Directory

All integers in sector zero are unsigned 32-bit big-endian values. FourCC values are literal ASCII bytes. No native pointers, host structures or CPU addresses occur in this directory.

| Byte range | Contents |
| --- | --- |
| 0 through 3 | EXC5 |
| 4 through 7 | Exact file length including padding |
| 8 through 11 | Record count from 1 through 24 |
| 12 onward | 20 bytes per entry, comprising FourCC, section ABI, byte offset, byte length, checksum |
| After records through 507 | Writer emits zeroes. Readers ignore this space after the directory CRC passes. |
| 508 through 511 | CRC32 of bytes 0 through 507 |

The first section starts at byte 512. Each following section starts at the next 512-byte boundary after its predecessor. Empty sections, gaps beyond alignment, overlaps, overflow, zero ABIs and trailing bytes are invalid. The writer emits zero padding. CRC32 uses the same convention as Python zlib. The file ceiling on these firmware builds is 209,408 bytes. C-2 V3.2 needs C2SP last for exact FAT end-of-chain accounting. Insert additional targets before it. The packer requires unique tags. Each loader rejects duplicate instances of its own target and can ignore unknown sections. Each loader verifies only the contents it uses. CRCs detect corruption and provide no authenticity guarantee. Use trusted C-2 binaries because that target executes native code.

| V1.3 record | ABI | Start | Bytes | Checksum |
| --- | ---: | ---: | ---: | --- |
| C7UI | 2 | 512 | 906 | C558421E |
| Alignment | | 1418 | 118 | |
| C2SP | 4 | 1536 | 55160 | 891C8100 |

The 56,696-byte file includes a 512-byte directory. The new C7UI program occupies its own sectors. It can change without altering C2SP or its RAW producer ID. The [builder and inspector](source/core-v1.3-rc1/bundle.py) define the layout. The inspector validates the envelope, section checksums and Olympus headers. Guest tests additionally verify execution contracts.

## Service discovery

The [bit assignments](source/core-v1.3-rc1/hal/hal.h) are additive. Treat an absent service as unavailable and ignore extra offered bits. A requirement matches when every required bit is present. Never infer a control from the model name or firmware release string. These are service classes, not identical implementations on both cameras.

| Mask | Service | C-2 | C-720UZ |
| --- | --- | --- | --- |
| 0001 | RAW | Four slots | Persistent toggle |
| 0002 | Preferences | EXS2 | C7P1 button mapping |
| 0004 | Rear Flash gesture | No | Yes |
| 0008 | AF | Yes | No |
| 0010 | WB | Yes | No |
| 0020 | FILM | Yes, requires WB | No |
| 0040 | Scripts | Yes | No |
| 0080 | Exposure | Yes | No |
| 0100 | Display | Playback scanlines | Live dual-plane panel |

**C-2** advertises 0x01FB in the upper half of the 32-bit EXS_BIND_EXT capability word at services_ext + 28. The lower half retains the established loader service flags. This native application requires RAW, preferences, exposure, display, the validated partition API, state and storage callbacks. A missing required binding leaves the application inactive. Firmware publishes AF1, WB2 and FLM1 mailboxes only when supported. FILM also requires the nine-bank directory layout and WB. The Core uses the mailbox tags for AF, WB and FILM, and the script bit for the Scripts tab and Lua setting. Both label rendering and key traversal skip absent tabs. The AF fixed-focus warning remains a temporary shooting condition. The [mask test](evidence/capabilities.json) varies only the simulated firmware descriptor and checks both directions.

**C-720UZ** advertises 0x0107 in the little-endian USER word exs_services at 0x400B3224. The interpreter snapshots it on load at 0xC0122348. Display and the Flash input route are required. The interpreter verifies the program first, filters its rows against the mask and removes empty pages. The same index maps selection, paint and OK. Mandatory operation requirements cannot be omitted by the card. Missing preference service hides remapping. With the service available but no usable mirrors, remapping stays session-only. Without RAW, both gestures open or close the menu. The [reduced-service tests](evidence/gui.json) substitute masks on a simulated copy.

## C7UI ABI 2

All internal 16-bit integers are little-endian. Fixed strings use NUL-terminated uppercase ASCII in the supplied font. Keep the terminator within the allocated field. The independent section checksum covers every byte in the program.

| Offset | Field |
| --- | --- |
| 0 | GUI2 |
| 4 | HAL revision 0x0101 as a 16-bit integer |
| 6, 7 | One-byte page and row counts |
| 8 | Two pairs of tap and hold operations, indexed by saved mapping. Each pair permutes RAW and Menu. |
| 12 | Five-byte brand field |
| 17 | Five 21-byte messages for normal, saved, session, failed and busy |
| 122 | Page descriptors, 16 bytes each. First row and count as bytes followed by a 14-byte title |
| After pages | Row descriptors, 36 bytes each. Two 16-bit values for action and required services, then a 12-byte title and two 10-byte values |

Pages partition the entire row list in order. C-720UZ V0.2 permits 1 to 8 pages and 1 to 32 rows within 1,344 bytes. Three rows fit on screen simultaneously. The card defines the list, page order, labels, values, messages and bindings. The interpreter supplies navigation and bounded operations. Actions 1 through 10 are RAW, menu gesture only, remap, close, information, theme, row wrapping, cursor recall, mirror availability and hold assignment. Unknown operations require an interpreter update. Theme, wrapping and cursor recall reset at restart. Display rendering does not reread card sectors during navigation.

The cached program at 0xC01242AC ends before the FAT at 0xC0124800. Sector I/O remains at 0xC0122600, with the original 6,656-byte shadow at 0xC0122800. Reads follow mounted FAT12 or FAT16 links only as far as the selected section. Directory scans still require a terminator within the root bound or first subdirectory cluster. The code does not perform general filesystem repair or detect every possible cross-link. No new use of the live-only MiB occurs.

## C2SP ABI 4

This section is an independent big-endian SPBE image. Its 80-byte header starts with EXSPK1 and two NUL bytes, the 32-byte Global stock fingerprint, then 32-bit ABI, header length, largest image, memory budget, entry, bank count, section length, body CRC, header CRC and format. The header CRC covers the first 72 bytes. The format is checked separately. The section checksum equals the body CRC from byte 80 to the end and is also the EXR1 producer ID. The loader checks both CRCs. The 432-byte bank area contains the SPBE identity, API, version 0x10003, flags, fixed helper digest and 16-byte bank records. Bank offsets are section-relative. Each bank carries byte size, relocation count, entry and BSS as halfwords followed by CRC and offset as words. The nine banks occupy 54,648 bytes. The directory tail after the ninth descriptor is cleared for FILM state, independent of the C7UI program.

C-2 V3.2 streams at most one payload sector per loading idle. It checks the directory again, skips other payloads without installing them and rebases its file cursor once at C2SP. It reserves only the 54 KiB rounded native image in the existing 512 KiB partition. Tier 1 stays at 14,647 bytes. The largest stored bank is 8,636 of 8,704 bytes. The catalogue has only 68 bytes of headroom. New large C-2 features should split work between banks and explicitly move the FILM mailbox before adding descriptors. A 24-bank synthetic load exercises the loader with FILM unavailable.
