# EXS-Harness issues and limitations: GUI input follow-up

Investigation date: 10 December 2026. **EXS-Harness Standard V1.3** and
**EXS-Harness Full V3.3** remain frozen and unchanged. This document distinguishes
demonstrated firmware defects, project-local test gaps and emulator limitations.
It supplements the earlier report preserved in the V1.4.1 / V0.2.1 release.

## Versions and exact inputs

| Item | Version / SHA-256 |
| --- | --- |
| Standard | V1.3; manifest `c603831decd9e5e37697812263568a4ed7c747d69b56a2b2b76431c6c8ab73e2` |
| Full | V3.3; manifest `a00ba6c640a83f171d0ac105c81de503d0ab5a1f0b65f3c6abc3b37edbebe667` |
| Runtime | Repository CPython 3.13.17 / Unicorn 2.1.4; MB86904 SPARC32 big-endian model, not an MB86833 implementation |
| Stock | Global SR973 v973u-75 package `9f31654d28d79da8b926181a54b1be99b00bca594530e12d8e2a42364bc5bed8` |
| Failed firmware control | V1.4.1 `629a1535ae5cd47a59e15d13cc741447ab723c97058e2a4cdae8f3ef7998691a` |
| New firmware | V1.4.2 `0420b910b34e5e4fd807c2eac7ac5f73d958cca29e203fea34c3a656a6056070` |
| Unchanged Core in both tests | V0.2.1 `3f7cf662e6a09bd89bd4c80ac751a7ed3d717b4844ad5c2b79d4d5eff32a7bcd` |

Full integrity verification and doctor passed before execution investigation.
Packaging independently checks both pinned harness inventories and all frozen
firmware/Core inventories before and after copying artifacts.

## New finding: previous local tests treated the bug as success

In both V1.4 and V1.4.1, `c2_receive` returned **zero** after the Core consumed
a class-E button. Original instructions at `0x9ae04..0x9ae10` test this result;
zero branches to `0x9ad00` instead of normal dispatch. This skips the stock
completed-message path at `0x9b36c..0x9b680`, including MCU control services
`0x2bfc4` and `0x2a51c`. Their stock implementations construct outgoing MCU
packets. The camera's MCU reaction to omitting those packets is not modeled.

The project-local GUI helper supplied a successful `0x29368` return, then
asserted that consumed GUI input returned zero. Its main-loop test deliberately
stopped at `0x9ad00` and counted that branch as a pass. It never required the
normal completion services to run. This was an **incorrect local oracle and
integration boundary**, not an identified defect in Standard or Full. Repeating
that oracle, or adding files to SCRIPTS, could not detect this control-flow bug.

V1.4.2 moves ownership to the normal class-E dispatcher CALL at `0x9afd4`.
The receiver retains the stock status and copied packet. New `verify_input.py`
executes the original receiver and foreground through dispatch and completion.
The exact preserved V1.4.1 binary opens the GUI but omits completion in the same
fixture; V1.4.2 completes the path, toggles HELLO, changes categories, closes
through EXIT and a single DISPLAY, and forwards unowned keys. Real receiver
timeout state still takes the no-message branch. Update/unsupported mode with
a poisoned resident pointer forwards to the original handler without touching
Core memory. The old negative control is required to reproduce the bug.

This test seeds a ready MCU packet and supplies interrupt mask/unmask helpers,
outgoing control services, stock drawing and delays at explicit boundaries.
It verifies **which unchanged services the foreground calls**, not their
electrical effects or autonomous delivery of subsequent physical buttons.
Evidence: `evidence/input-final/checks.json`, the retained source verifier,
and independent stock disassembly under `evidence/foreground-investigation/`.
Ghidra exports contain warnings; original bytes and independent SPARClite
disassembly establish the branch and CALL targets used in this conclusion.

## Other measured issues and limits retained from the investigation

| Issue | What the evidence establishes | Remaining limit |
| --- | --- | --- |
| Native storage substitution | Loader/GUI tests execute raw wrappers and substitute dispatcher `0x1d65c` sector completion. | They do not execute the entire NAND/ECC chain under the Core on one CPU. |
| Combined CPU/window experiment | A deeper Core run faults, and a direct unchanged stock `0x20098` control also faults in the combined fixture. | That fault cannot be attributed solely to Core nesting or used to prove an MB86833 hardware window fault. |
| Isolated storage worker | Full NativeCard runs original NAND/ECC code on a separately initialized CPU and checks bytes, guards, ECC and transactions; caller executes its raw wrappers. | The explicit CPU boundary is not a full single-CPU board run, interrupt model or camera test. |
| Instrumentation ordering | Adding a UC_HOOK_BLOCK observer after translation missed cached blocks; installing before first execution observed raw reads. | Instruction estimates depend on instrumentation state and are not cycles or physical latency. |
| Instrumented SPARC returns | Existing measured probes fault with instruction hooks/counts while uncounted native control flow completes; divscc is unsupported in all tested modes. | Compare modes before blaming firmware; declared helper substitutions do not certify the ISA or interrupt/spill behavior. |
| Palette preview | Previous synthetic RGB assigned dark to index 1; camera showed white. Native stock palette setup supports 1 white, 2 black and 6 gray. | Matching packed slots does not prove LCD color, timing, aspect or JPEG/OSD plane composition. |
| GUI work budget | Core V0.2 rebuilt the whole GUI per idle. V0.2.1 bounds painting to 16 rows and ceases card reads/redraws after scan completion; 600 quiet ticks pass. | Ticks and block estimates are not two minutes of uptime. A dispatched stock card read is synchronous; DISPLAY cannot be assumed to interrupt a stalled read. |
| Physical input and power | User confirms V0.2.1 label, HELLO listed, all controls dead, and one unusual photo-over-GUI run before another hang. | No binary packet/card capture, full MCU model, new timed shutdown or proof of a watchdog owner exists. |
| Updater model | Exact-byte audits preserve updater/dependencies; original parser, checksum rejection and RAM workers program/restore modeled NOR. | This does not establish cold boot, physical programming, or recovery when the camera cannot reach its updater. |

The earlier detailed report and failing controls are retained under
`evidence/previous-investigation/`; that report's successor meant V1.4.1 and
its initial pending camera state is historical. V1.4.1 / V0.2.1 subsequently
failed on camera, including the one-file listing test. **V1.4.2 has passed
offline checks only; physical success and the power-off mechanism remain open.**

No harness update was required or performed for this correction. New probes,
results and documentation live in the EXSpark project outside frozen harnesses.
