# Write a script for EXSpark Core V1.0

On a fresh card Lua starts OFF. Only FEATURES can enable it in the GUI. A saved ON choice persists. The SCRIPTS tab lists up to eight 8.3 basenames in directory order. Select one with UP or DOWN, then OK. Selecting another replaces it. OK on the active row stops it. Disabling Lua clears the active selection. Wait for SAVED before leaving playback.

## Prepare a script

Put ASCII files such as LIVE.LUA under `SCRIPTS` at the root of a local staging tree. Use one to eight letters, digits or underscores for the basename. Rebuild the caches after every source edit. From this extracted package run the following command against the local tree.

~~~powershell
python -B tools/prepare_card.py .\card
~~~

The compiler preserves the source and regenerates matching .LBC files. It creates only missing settings mirrors. Transfer the source and cache together after shutdown. Keep the directory small enough to fit in the first cluster, including its end marker. The loader expects complete pairs, reads the directory for names, and checks the selected source CRC, cache header, length and body checksum before execution. Older EXSLUA1 caches require recompilation. An incomplete catalogue can show NO SCRIPTS. Malformed files or card faults can disable saving for this session.

## Language

EXSLUA2 is a small compiled subset. It supports nonnegative 31-bit integers, booleans, nil, short ASCII string literals, variables, local declarations, if/then/else, while/do, break, return, addition, subtraction, remainder, comparisons, and/or/not. A negative result, arithmetic overflow or invalid operand stops the script. Strings are constants in the compiled pool. External Lua libraries, arbitrary native calls, floating point and file access are unavailable.

Each source and cache is at most 384 bytes. There are eight variable slots and six stack entries. A cache holds at most 40 instructions, with at most 40 executed per eligible live callback. Delay uses these callbacks as ticks. Switching shooting context resets the script. Capture and metering use the native path. Script termination and errors release its claim.

| Call | Effect |
| --- | --- |
| `exsapi.live_view()`, `exsapi.ticks()`, `exsapi.delay(n)` | Live context, callback counter, or yield for up to 65,535 ticks. |
| `exsapi.osd_claim("AUTO")` | Returns a numeric slot ID or nil. A literal S1, S2, S3, S4, S5 or RSlot can replace AUTO. |
| `exsapi.osd_size(w,h)`, `exsapi.osd_at(x,y)` | Stage a size and request a custom rectangle. A failed move keeps the prior claim. |
| `exsapi.osd_text(x,y,value)` | Show one text line at a slot-local offset. Up to 13 characters at five logical columns per glyph, nine rows high. The line must fit. |
| `print(value)`, `exsapi.draw_text(x,y,value)` | Use AUTO or a fixed custom position on the logical screen. Values can be short strings or integers. |
| `exsapi.clear()`, `exsapi.osd_release()` | Hide text while holding the slot, or free the slot. |

The 230 by 240 grid uses a top-left origin. S1 starts at (60,204), S5 at (60,12). Each is 104 by 20. The 40 by 60 right slots start at x 174 and y 12, 72 and 132. RSlot is 40 by 180. Native mode, ISO, RAW, EV and manual control areas are protected. AUTO retains a suitable fixed claim, then tries S5, S1 and the right stack. A tall widget starts on the right. Only an explicit RSlot request takes the whole column. The hardware display and stock warnings may further limit visibility.

Try [LIVE](card/SCRIPTS/LIVE.LUA), [COUNTER](card/SCRIPTS/COUNTER.LUA), [COLUMN](card/SCRIPTS/COLUMN.LUA) or [CUSTOM](card/SCRIPTS/CUSTOM.LUA). The one-line interface does not implement the proposal's drawing-list or shape APIs.

## Custom placement

The display uses 230 logical columns by 240 rows, with the origin at top left. [BADGE.LUA](examples/BADGE.LUA) asks for a 40 × 18 rectangle at (58, 90). Its text uses coordinates relative to that rectangle. AUTO requests a free slot if another overlay already occupies the position.

~~~lua
-- Claim a custom 40 by 18 box. Fall back to an available slot.
exsapi.osd_size(40, 18)
local box = exsapi.osd_at(58, 90)
if not box then
  box = exsapi.osd_claim("AUTO")
end
while box do
  exsapi.osd_text(2, 4, "MY C2")
  exsapi.delay(32)
end
~~~

[PULSE.LUA](examples/PULSE.LUA) updates an S3 counter. To try these additional examples, copy their source files into the local card/SCRIPTS folder before compiling. The original four scripts already have matching caches in the ZIP.

**Live view only.** ISO selection, metering and RAW transfers take priority. Delays count eligible preview callbacks and vary with camera activity. Scripts cannot create files or control the shutter. The memory monitor sits above the other EXSpark layers without occupying a script slot.
