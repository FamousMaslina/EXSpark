# EXS-Harness issues and limitations identified during the EXSpark GUI investigation

Assessed 10 December 2026. This report concerns **EXS-Harness Standard V1.3**
and **EXS-Harness Full V3.3**, including the boundaries of project-local tests
which use them. Both frozen releases remained unchanged. A limitation of a
local fixture is identified separately from a demonstrated harness defect.

## Exact environment and investigation inputs

| Item | Identity |
| --- | --- |
| Standard | V1.3; manifest SHA-256 `c603831decd9e5e37697812263568a4ed7c747d69b56a2b2b76431c6c8ab73e2` |
| Full | V3.3; manifest SHA-256 `a00ba6c640a83f171d0ac105c81de503d0ab5a1f0b65f3c6abc3b37edbebe667` |
| Python / Unicorn | Repository `.venv`, CPython 3.13.17, Unicorn 2.1.4 |
| Emulated CPU | Full's Fujitsu MB86904 SPARC32 big-endian model; camera CPU is MB86833 SPARClite |
| Stock input | Global SR973 `v973u-75`, package SHA-256 `9f31654d28d79da8b926181a54b1be99b00bca594530e12d8e2a42364bc5bed8` |
| Failed camera pair | Firmware V1.4 `7cdbc0ab708cac6a0ab1fa12371111a1953cdfbaaa7ac8b357ee755108589942`; Core V0.2 `d27a528d9e2bcf471dd9a7f6ea12c5df634a42fe762a57c059f3bfa2546f84cb` |
| Successor under offline test | Firmware V1.4.1 `629a1535ae5cd47a59e15d13cc741447ab723c97058e2a4cdae8f3ef7998691a`; Core V0.2.1 `3f7cf662e6a09bd89bd4c80ac751a7ed3d717b4844ad5c2b79d4d5eff32a7bcd` |

Integrity verification and Full doctor passed before execution work. Integrity
authenticates these local inventories; it does not validate camera behavior.
Standard supplies the shared stock contracts and tools. Full supplies the
partial board/NAND model and native execution primitives used here.

## 1. Earlier integration tests omitted the deepest storage execution

The V1.4 project-local `verify_native.py` executes the real raw sector wrappers
and stops at stock NAND dispatcher `0x1d65c`. Its host fixture places a sector
in the shared buffer and supplies completion. Thus its 34 passing cases cover
loader parsing, allocation, relocation and the supplied I/O outcomes, not the
entire NAND/ECC call chain beneath the running core.

The V1.4 GUI tests inherited that substitution. They exercised navigation and
exact framebuffer bytes, but could not establish that directory reads were
safe in the real foreground call context. This is a **coverage limitation of
the project-local tests**, not evidence that Full's native NAND worker was
incorrect. Its omission mattered: the camera subsequently froze after opening
the GUI and powered off at about 90 seconds, on three reported attempts.

Evidence: preserved V1.4 release `source/fw-v1.4/verify_native.py`, and
`camera-returns/fw-v1.4-core-v0.2-observation-2026-12-10.json` in the loader root.

## 2. A deeper native run exposed a CPU/context limitation, with a failing control

`probe_runtime.py` combined the resident core with Full's initialized 32 MiB
NAND fixture and allowed the stock dispatcher/ECC path to execute. The original
core path faulted after a substituted positive-operand division helper, with
an exception at the stock raw-wrapper return/delay slot near `0x20170` and a
damaged-looking return window (`i7=1`).

Crucially, a **direct stock `0x20098` control also faulted** on this combined
fixture. That invalidates attribution of this emulator fault solely to V0.2,
and does not prove a camera register-window fault. A core-specific hardware
root-cause claim would be unsupported. Register-window depth/model behavior
and fixture composition remain unresolved; MB86833 interrupt/trap behavior
is not established by this MB86904 configuration.

Retained results: `baseline-runtime-v2.json`, `successor-runtime-a.json`, and
their corresponding failure records under this investigation directory.
The first `baseline-runtime.json` run instead stopped because two NativeBlocks
runners had installed stop hooks on the same CPU. That was a local probe setup
error; it was corrected by closing the inactive runner before continuing.

The passing successor storage check therefore makes two narrower claims:

- The caller executes its stock raw wrappers after the core and bridge callback
  windows have unwound. Observed `0x20098` entry SP is `0x17ff320`, matching the
  fixture's outer caller SP; emitted CALL/RESTORE tails are independently checked.
- At each dispatcher boundary, **a separate Full NativeCard CPU** executes the
  stock NAND/ECC worker and checks sector bytes, ECC, transactions and guards.
  Its output is then supplied to the caller. This does not constitute a complete
  single-CPU board run, native boot, interrupt nesting or a physical card test.

## 3. Adding a block observer after translation missed cached blocks

During work measurement, a `UC_HOOK_BLOCK` observer added after the loader had
already executed recorded no `0x20098` entries even though four reads completed.
Installing it **before the first emulated execution** recorded those entries
and changed the measured instruction estimates. Existing translated-block
cache state affected this instrumentation on the installed Unicorn build.

Evidence: `evidence/responsive-b/responsive.log` versus
`evidence/responsive-c/checks.json`. The former recorded reads `[0,17,129,257]`
but an empty raw-entry observation list. The latter recorded four raw entries.

This is a demonstrated **instrumentation-order limitation in this local
Unicorn setup**. Block-derived instruction totals are approximate and must
state hook timing. They are not hardware cycle counts. The new observer is
installed before execution; it uses no instruction hooks or instruction-count
limit. Functional runs without that observer are retained separately.

## 4. Pixel agreement did not establish the camera palette

The original preview assigned synthetic RGB colors to packed 3-bit indices.
Index 1 looked dark there, but the owner observed a white panel. The native
framebuffer comparisons correctly checked the indices and still could not
establish their physical colors. This is a **preview/fixture limitation**.

Fresh stock exports show `0x6cdd0` passing `[0xfe,0,0]` for index 1,
`[0,0,0]` for index 2 and `[0x80,0,0]` for index 6 to `0x13264`, which writes
the corresponding ASIC palette registers. The successor uses these neutral
entries for white, black and gray. It does not change stock palette registers.
See `palette/` and `palette-disasm/` for the export and independent SPARClite
disassembly. `evidence/palette-native.json` also executes the unchanged setup
and setter to a native return, observing neutral register triplets
`[254,0,0]`, `[0,0,0]` and `[128,0,0]`. The ASIC registers in that test are
ordinary mapped backing; electrical output is not modeled.

The revised preview reflects those neutral entries. It remains a reconstruction
of stored OSD slots, not calibrated LCD output, panel aspect, analog timing or
picture-plane composition. A camera test must confirm the new appearance.

## 5. Routine-level success did not measure foreground responsiveness

The previous GUI tests verified final images after complete callbacks. They
did not bound the work performed before the foreground could process another
message. V0.2 rebuilt the whole 240-row menu on every idle tick, including after
the directory scan finished. This was an application design problem that its
functional test oracles did not reject.

The successor test bounds painting to 16 rows per callback, verifies at most
one physical read request per tick, and checks that idle does no further card
reads or screen regeneration once the catalogue is complete. The retained
passing measurement observed at most 16 changed rows, a peak of 84,511
block-derived instructions during the measured startup/scan callbacks, and
498 per steady idle callback over 600 ticks. These figures describe the
stated instrumentation/fixtures, **not camera latency or 90 seconds of uptime**.

Evidence: `evidence/responsive-c/checks.json`; the release also includes the
final-source responsive report. The generated images have independent packed
framebuffer oracles, and ordinary navigation tests run without the work observer.

## 6. The 90-second camera cutoff remains outside the demonstrated model

Neither Standard V1.3 nor Full V3.3 establishes the camera's complete MCU power
management, watchdog ownership, serial event deadlines, interrupt nesting or
MB86833 window spill/fill behavior under this workload. Synthetic key delivery,
ready/busy polls and foreground boundaries do not reproduce those mechanisms.

Consequently, a passing offline patch cannot establish why the camera shut off
at about 90 seconds, distinguish watchdog reset from another power transition,
or prove that the hang is fixed. No firmware delay or watchdog modification was
justified from the timing report. Physical testing of the exact successor pair
is still required, including responsiveness while reading and after empty lists.
Queueing removes custom callback frames but does not make an individual stock
read preemptible; a physical I/O stall could still delay DISPLAY processing.

## 7. Other inherited boundaries relevant to interpreting these results

- Full's NAND input is immutable and initialized with host-supplied logical
  translation, OOB labels/ECC and a mapping table. It is not native card mount,
  CIS discovery, wear history, real NAND latency or bus electrical validation.
- `divscc` remains unsupported in Unicorn. The existing Full NativeCard worker
  substitutes only its declared nonnegative division/remainder cases. A passing
  run does not validate arbitrary arithmetic helper operands or CPU semantics.
- The stock OSD repaint test executes the metadata parser/open/close and repaint
  control path, but drawing/MMIO helpers are explicitly substituted. Exact OSD
  restoration, scanout and file-driver concurrency remain camera questions.
- Native modeled NOR programming and restoration check the copied worker and
  declared NOR device model. They do not prove physical flash programming,
  power-loss survival, or forced recovery from a camera unable to reach the updater.
- Standard's shared contract suite is valuable for its specific stock vectors;
  it does not include this custom GUI as a complete initialized C-2 system.
  Ghidra export completion likewise does not validate decompiled C semantics.

No frozen harness source, version or manifest was changed for this investigation.
The corrective checks and artifacts live outside both harness release folders.
Future integration should retain the failing controls, label each substituted
layer, instrument before translation, bound per-callback work, and keep camera
observations separate from the passing offline gates.
