# V3.0 / V1.0 validation

[Physical C-2 results](README.md#camera-results) and [build hashes](README.md#build-identity) identify the tested pair. The separate results below come from EXS-Harness Full 3.5 using Global firmware and synthetic camera state. Display previews show the Core render in emulation.

| Test | Result |
| --- | --- |
| [Binary audit](evidence/audit.json), [rebuild](evidence/reproduction.json) and [updater](evidence/updater.json) | All 129 application spans accounted for. Identical binaries rebuilt from source. Modeled update and complete stock restoration passed. |
| [Startup](evidence/boot_edges.json), [heap pressure](evidence/pressure.json), [allocator](evidence/pool.json) | 34 loader cases and four incompatible pair rejections. Four absent or incorrect startup choices still allowed manual launch. The 14,647-byte request preserves the existing 4,096-byte probe. Extreme pressure can still trigger stock warnings. |
| [JPEG boundaries](evidence/bounds.json) and [mode restrictions](evidence/stock_modes.json) | 14 sequences including retries, allocation pressure and expected errors. The pre-existing print-order and capture restrictions remain in effect. |
| [Combined display](evidence/combined.json), [memory checks](evidence/shown.json) and [layout](evidence/layout.json) | Tested five graphics alignments, a counter under the memory band, a panel repair and two user-written examples. A complete pattern inversion counted 425,984 changed bytes. |
| [ISO](evidence/iso.json), [meter](evidence/meter.json), [modes](evidence/modes.json) and [timing](evidence/timing.json) | Six ISO options and 37 timing commands checked. Timing commands alone cannot establish physical shutter speed. |
| [RAW](evidence/raw-results.json), [slot cycle](evidence/slots.json) and [combined capture](evidence/visible.json) | 20 RAW controls, four-slot exhaustion, release and reuse. One simulated capture with Lua and visible monitor wrote 4,813 sectors, changed no other sector and made no pool accesses during the RAW job. |

The fixtures substitute parts of NAND, MCU, display, cache and encoder behavior. The optional monitor samples a known pattern and can miss transient writes. Neither the fixture results nor the camera observations establish continuous hardware isolation or forced recovery.
