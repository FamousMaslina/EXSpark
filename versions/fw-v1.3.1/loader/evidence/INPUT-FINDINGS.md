# UP findings, 10 December 2026

User report: Core v0.1.1's panel is stable, automatically opens on the launcher,
hides on UP, but needs UP held to reappear. Leaving/revisiting the launcher resets
that behavior. The verbatim report is preserved separately in camera-returns.
No raw MCU event capture was supplied; the effect of releasing a held UP was
not separately described in that report.

The earlier assumption that subtype zero ended UP was wrong. The stock main
class-7 branch at `0x9b350` reads the subtype and calls `0xb6f60` at `0x9b364`.
That function forwards `0/0x0a/0x0b/0x0d/0x0e/0x0f` to the state handler
`0xa6878`. The state table at `0xa6be0` selects `0xabe00` for playback states
1 and 2. Its table at `0xabe34` maps:

| Subtype | Branch | Stock effect |
| --- | --- | --- |
| `0x0a`, `0x0b` | `0xac3d8` | Set byte `0x17f081b` to one |
| `0x0f` | `0xac3ec` | If armed, clear the byte at `0xac404`; follow tele/zoom path |
| `0x00` | `0xac5e8` | If armed, clear at `0xac600`; follow the other zoom path |

Independent SPARClite output is in `stock-up-disasm/` and
`stock-playback-keys/`, including raw ranges, invocation and logs. Existing
Ghidra exports have unreachable-block warnings, so their C alone was not used
as proof. `stock-key-probe.json` executes the original entry with playback state
1 and explicit flag fixtures. A/B set the flag; F/0 clear it. F exits before
image work when the image-present word is zero; active 0 stops before UI helper
`0xa2544`. No stock helper is replaced in that probe. This confirms instruction
semantics, not MCU press timing.

In V1, A emits EXS_UP, F emits EXS_LEAVE and falls through to stock, while zero
may be swallowed as EXS_RELEASE. With the exact 0.1.1 core, the native test shows
automatic visible -> A hidden -> F hidden -> A visible -> F hidden. Repeated A
also toggles repeatedly. This supplies a concrete explanation for the reported
symptom without treating a modeled event sequence as a camera capture.

V1.1 translates A/F into one owned UP gesture. Its allocated reserved word is
the latch, reused without changing the state layout or memory requirement. F
clears an owned latch even when the context is temporarily busy or has changed;
duplicate F in supported playback is consumed. Other keys keep stock dispatch.
No timer, synchronous key query, additional hook or guessed RAM key bitmap is
introduced. The existing card core and all display code remain exact v0.1.1.

`input-final/checks.json` reproduces the old failure and tests new routing,
including the actual main-loop branch/CALL/return, on three playback paths.
`native-a/` retains the 34-case loader matrix; `patch-audit-a.json` independently
checks byte preservation and DPOF/ELF/state use; `updater-a/` checks acceptance
and modeled stock restoration, including resident-pointer poison controls.
Physical taps, release delivery, held repeats, quick view and continued normal
playback remain the camera test in TESTING.md.
