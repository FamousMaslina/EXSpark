# EXSLUA3 scripting guide

EXSpark Firmware V3.0 · Core V1.6 · HAL V1.3 · C-720UZ

## First run

With the default controls, hold Flash for one second in live single-shot mode with the head down. Press LEFT from FEATURES to open SCRIPTS. Turn off DISPLAY / PC LINK before running a script. Select TEST with OK, then press OK on RUN. The panel closes. Reopen SCRIPTS to see DONE and OUTPUT 55. TEST does no photography. INTERVAL and BRACKET **do take photos**.

Only one selection and one run exist at a time. Startup discovers up to 16 valid short filenames in the first 32 directory sectors of the shooting card's root SCRIPTS folder. Names use one to eight uppercase letters, digits or underscores and the .XL3 extension. The initial scan runs when the mounted Core loads at the first eligible idle event or menu gesture. The firmware checks the directory again before starting. Nothing runs automatically. Selection lasts for the session.

Press a physical control to stop the script. Prefer an arrow. Olympus may still handle that control. A shot already submitted can finish. Wait for storage activity to finish. Changing mode, losing a safe shooting context, an AF error or a failed save can stop a run. Reopen SCRIPTS for status. A prior print value can take the place of the line number. No automatic retry follows an uncertain save.

## Build a script

Use Python 3 on the PC. From the extracted package run

~~~powershell
python -B exslua3.py examples -o compiled
~~~

Copy the desired .XL3 files to SCRIPTS on the shooting card. Source stays on the PC. The included shooting tree has precompiled examples. This is the EXSpark Lua dialect and portable bytecode, incompatible with luac, EXSLUA2 .LBC and PC LINK JSON. Only use scripts from trusted sources. CRC checks detect damage and do not authenticate authors.

~~~lua
--@ram 512
--@require shoot
--@require set_iso
local levels = {100, 200, 400}
local positions = exs.array(3)
local old = exs.iso()
for i = 1, #levels do
    exs.set_iso(levels[i])
    exs.sleep(1000)
    exs.shoot()
    positions[i] = exs.position()
end
exs.set_iso(old)
print(positions[3])
~~~

The example records a lens position code, not a physical distance. Changes apply immediately. They are not rolled back on cancellation. A later manual preference save can persist script changes. Scripts cannot directly save preferences, write files, enable PC LINK or call arbitrary machine addresses.

## Sizes and language

| Resource | Contract |
| --- | --- |
| Source | 1 through 65,536 ASCII bytes normally. Add `--@extended 1` for up to 262,144 bytes. |
| Program | Up to 524,288 instructions, 4 MiB of logical code. Code streams independently of the variable budget. |
| `--@ram N` | Required data budget in bytes, multiple of four, minimum 64. Default is the port's capacity, 3,072 on this camera. An oversized request is refused. |
| Variables | 768 four-byte slots at maximum budget, shared by variables, arrays, arguments, temporary values and call frames. Leave expression headroom. The compiler allocates slots per declaration, including block locals. |
| Functions | Named, top-level, up to 255 parameters. Calls use three additional protected slots plus arguments, locals and expression values. Recursive calls use the VM stack. |
| Execution | Up to 64 instructions or one HAL call per slice. The interpreter stops after one million instructions without a shot or positive sleep. Source expression nesting limit 64. |
| Arrays | Use `local a = {1, 2, 3}` or `local a = exs.array(32)`. Fixed length, one-based, integer elements, four bytes each. `#a` gives the length. Invalid indices stop the run. Arrays cannot be passed as values or resized. |
| Numbers | Signed 32-bit integer arithmetic with the bottom three codes reserved for nil and booleans. Arithmetic wraps at 32 bits and rejects reserved results. Division by zero stops the script. `/` truncates, `//` floors and `%` follows floor division. Scale fixed-point inputs to avoid intermediate overflow. |

Use decimal integers, true, false, nil, locals, globals, if/elseif/else, while, numeric for, break, return, arithmetic, comparisons, and/or/not and single-line comments. Zero is truthy. Compare numeric switches to 1 explicitly. Functions take exactly their declared arguments and return one value. No general tables, closures, first-class functions, multiple assignment, floating point, general strings or standard Lua libraries. String literals are service names for `exs.has("shoot")`. Source line diagnostics saturate at 65,535.

## HAL calls

Use `exs.name()` to read. For each writable row use `exs.set_name(integer)`. Unsupported or unsafe requests stop the run. A service being present does not guarantee that the current mode permits it. Use one `--@require name` line for each mandatory service, up to 96. Check optional capabilities with `exs.has("name")`.

| Read and write | Values |
| --- | --- |
| iso | 0 for Olympus, 80, 100, 125, 160, 200, 250, 320, 400, 500, 640, 800, 1000, 1250, 1600 or 1800 |
| raw | 0 JPEG, 1 RAW, 2 paired |
| jpeg | 0 Auto, 1 Small, 2 Normal, 3 Fine, 4 Best. Primary single HQ or SHQ only |
| wb | 0 Olympus, 3000, 3700, 4000, 4500, 5500, 6500 or 7500 Kelvin. 65535 reads as locked |
| auto_min, auto_max | ISO 80 through 1600 from the list. Keep minimum at or below maximum |
| auto_iso, exif, af_tune, af_retry, af_label, bulb | 0 off, 1 on. Bulb still requires physical shutter contacts |
| manual, coarse, color | 0 or 1. Color 0 white, 1 red |
| magnify, peaking, area, density | Same menu order, starting at 0. Maximum 3, 2, 2 and 4 respectively |
| theme, stop_rows, recall | 0 or 1 for light panel, stop at ends and reopen last page |
| flash_tap, flash_double, flash_hold | 0 None, 1 RAW, 2 EXSGUI, 3 Olympus ISO, 4 paired, 5 EXSpark ISO |

Other calls use the same `exs.` prefix.

- `hal()` returns 259 for V1.3, `model()` returns 2, `caps()` returns the service mask, `ram()` returns the granted byte budget. `ticks()` is a wrapping hardware counter, approximately 3 MHz. `live_view()` returns true in the eligible execution context.
- `sleep(ms)` yields for 0 through 3,600,000 milliseconds. Timing depends on application events. `shoot()` requests one guarded still through the native AF and release handlers. A completed focus miss can still produce a photo. Keep Bulb and active manual focus off. `shots()` counts confirmed saves this run. `focus_result()` reads the last coordinator status, 2 for lock or 3 for unconfirmed. The interval example sleeps **after** each completed save. Exposure and write time add to the interval.
- `dial()`, `zoom()`, `position()`, `native_iso()`, `native_wb()` and `pc_link()` read camera state. Native ISO is property 10. Native WB combines property 13 and property 14 shifted by eight. The PC connection and native menu remain under operator control.
- `focus_enable(1)` activates the existing manual-focus mode after `set_manual(1)`. The camera must already have a valid position. `focus_low()`, `focus_high()`, `focus_active()` and `focus_saved()` report the current state. `focus_move(code)` requests a bounded move using the lens worker. `focus_store(1)` remembers the position for this zoom, 0 clears it. `focus_enable(0)` releases manual adjustment. Do not infer the result of a stopped move from its target.
- For white paper, use Olympus AWB and fill the frame. `wb_sample(1)` begins sampling. Allow at least five fresh stable updates before `wb_lock(1)`. An invalid acquisition stops the script. `wb_sample(0)` cancels sampling and `wb_lock(0)` restores native WB.
- `print(integer)` or `exs.print(integer)` retains the last value on the SCRIPTS page. `exsapi.delay(ms)` aliases sleep.

## Optional memory

`--@cache N` requests a disposable code cache in multiples of 512 bytes. `--@workspace N` requests disposable scratch in multiples of four, minimum 64 bytes. Combined requests above 1 MiB fall back to streaming. This C-720UZ build always grants zero for both. The reserved live-view MiB has no verified physical ownership across capture cycles. All VM data and return addresses survive independently.

`cache()`, `workspace()` and `generation()` return current bytes and grant identity. A failed transfer invalidates both regions. Scratch indices are zero-based words. A revoked or missing grant makes `scratch_read(i)` return nil and `scratch_write(i,value)` return false. Never keep the only copy of a value there. For example

~~~lua
--@workspace 4096
local gain = 125
local generation = exs.generation()
if exs.scratch_write(0, gain) then
    exs.sleep(100)
    local cached = exs.scratch_read(0)
    if cached ~= nil and exs.generation() == generation then gain = cached end
end
print(gain)
~~~

## Port contract

Each 512-byte sector ends in a big-endian CRC32 of bytes 0 through 507. The header starts with EXSLUA3 and a zero byte, then big-endian 32-bit minimum HAL, source CRC, source length, logical code bytes, global slot count, RAM, cache, workspace, extension flag, required service count and service IDs. Data sectors contain source CRC, zero-based page number and 62 eight-byte instructions. Instructions hold an opcode, argument count, 16-bit diagnostic line and 32-bit immediate. Branch and function targets are unsigned byte offsets into the logical instruction stream, independent of sector padding. No native pointers or CPU tags occur in the file.

Keep service IDs stable and append new ones in the compiler and services.h. A port supplies checked sector access, HAL negotiation and calls, a scheduler and an optional revocable copy provider. The VM never keeps a pointer into optional memory. A future hardware provider must clear new grants, synchronize transfers with revocation, discard the cache on ownership change and stop access before returning the region to stock. The ARM and SPARC probes use synthetic providers. Only C-720UZ firmware currently integrates the runtime.
