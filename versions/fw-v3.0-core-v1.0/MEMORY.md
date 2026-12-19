# V3.0 memory and firmware placement

## Lifetime

The RC3.1 single-shot bank ends at 0x016B2000. Both gaps of 20 KiB and 4 KiB remain untouched. One foreground client holds two allocations from startup until shutdown. There is no lending, resizing, simulated photography or queue manipulation. The service still supports 24 first-fit records with complemented bounds and 32-byte alignment. The paired 52-byte revision 1 extension supplies capabilities 0x160F and pool version 0x52430201. Only OPEN, IDLE and LIVE_FRAME set the frame permission. Recheck both exact bases, sizes, aligned cursor and the service before rendering. If validation fails, latch the fault, stop pool traffic and render using resident state.

| Half-open range | Bytes | Owner |
| --- | ---: | --- |
| 0x016B7000 to 0x0171F000 | 425,984 | RC3.1 pattern, one initial fill and event-driven checks, 52 eligible callbacks per undelayed pass |
| 0x0171F000 to 0x01720000 | 4,096 | Rebuildable glyph masks shared by native, menu and Lua text |
| 0x01720000 to 0x01736800 | 92,160 | Two tab caches of 192 rows ? 240 bytes. Each row has a key, checksum and logical palette storage. Status lines render directly. |
| 0x01736800 to 0x01737000 | 2,048 | Unused tail of the feature allocation |

Cache bytes never supply control flow, file offsets, pointers or transfer sizes. A bad cached row checksum returns to the resident renderer. Cached glyphs only select whether to shade a pixel. A cache fault can still affect visible text. The monitor covers the 416 KiB pattern only. The first detected pattern mismatch also suppresses future use of the caches. The monitor excludes the full feature allocation, even if a tab has yet to render. Original cache invalidation runs before each read slice. Foreground input can pause work between 1 KiB chunks. Event deltas at publication, image opening, playback edges and index changes queue distinct passes. This cannot exclude transient or concurrent hardware writes.

## Tier 1 and paired ABI

The 14,647-byte request includes alignment slack of 31, loader state of 936, header of 80, then 13,600 resident bytes. At S+60 through +275 retain the original pool control, slots and counters at +268 and +272. The separate RAW continuation occupies +364 through +379. Its chosen slot base is at +380. Pairing and shooting fields use the retired header work area at +344. The staging sector remains +424. A 6,432-byte working region starts at +1016. Its 6,024 bytes of typed state include the VM, native and script descriptors, transfer store, private monitor underlays, cursor and scan state. The five 24-byte descriptors start at working offset 2,948. They cannot alias allocator records.

ABI 1 format 3 contains a 6,872-byte card image, 108 compact records and a 32-byte digest covering the fixed helpers. File length is 7,416 including the 80-byte header. Body CRC32 is 3D4569EF. The loader compares the complete expected header during discovery and again from the loaded file, verifies the CRC and validates ordered fixups before applying them. Types 0, 1, 2 relocate local words, HI22 and LO10. Type 3 adjusts a relative CALL into paired application NOR. The builder checks the targets and rejects NOR references back into the movable image. The loader copies the image backwards to S+7448 inside the 7,168-byte executable budget, zeros the working area, initializes metadata, publishes through the stock cache helpers and sets READY. The 4,096-byte headroom probe still precedes loading. Earlier encoding readers reject this pair.

## Application NOR

DPOF retains the bridge and imaging guards, with 8,124 formatter bytes and 1,920 writer bytes. The two failure stubs precede those interiors. The added helpers use 25,138 bytes inside nine disabled Movie regions. Fixed support routines are linked with the card source and exported into the firmware. The menu renderer and event dispatch load from the card. The exact offsets, lengths, instructions, original and replacement hashes are in patch-map.json. Addresses below are hexadecimal.

| Region start | Bytes | Displaced use and route |
| --- | ---: | --- |
| 94610 | 4,992 | Movie worker. 9441C skips to 95AC8. The local six-way switch at 94D64 and its table are bypassed. The two meter wait hooks remain outside this region. |
| B9878 | 1,176 | Movie encoder. B9870 returns zero. This area supplies the packed display service. |
| C406C | 832 | MOV playback. C4064 returns failure. RAW, time and ISO hooks retain original continuations. |
| C4B6C | 784 | MOV playback. C4B64 refuses. The foreground allocator lives here. |
| C72A8 | 888 | MOV metadata. C72A0 refuses. Meter, iris and relocation helpers live here. |
| C7660 | 4,380 | MOV parser. C7654 refuses before entry. The paired RAW slot protocol uses this body. |
| C89E8 | 3,704 | MOV tables. C89DC refuses. The only external stock call to the second routine at C94C8 was at C85B4 inside the retired parser. Script and preview helpers live here. |
| C98C8 | 1,694 | MOV encoder. C98C0 returns zero. Fixed assets live here. |
| CA178 | 6,688 | MOV writer. CA16C refuses. Native controls, row caching, monitor and exposure helpers live here. |

The independent audit checks the retained gates, original entry words, application spans, jump table and adjacent address materializations. Eight aligned words resembling interior addresses are consumed by the ordinary glyph reader, verified against stock in [the glyph audit](evidence/glyphs.json). Existing file handlers, updater workers, confirmation, startup records and DPOF reader are protected. Static scans cannot rule out every possible computed transfer. Physical update readback, continuous hardware isolation and shutdown timing remain unverified.
