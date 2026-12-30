# EXSpark version packages

Firmware and Core versions are independent. Existing packages retain their
original artifacts and labels; canonical mappings appear in current documentation.

[Core V1.5](z2-v1.1/README.md#core-v15-and-hal-v12) works on all three cameras. HAL V1.2 adds the Z2’s ARM interface. C-720UZ V2.0 and C-2 V3.3 keep HAL V1.1 and can use the same Core on SmartMedia.

| Package | Firmware / Core | Status |
| --- | --- | --- |
| [DiMAGE Z2](z2-v1.1/README.md) | Z2 V1.1 / Core V1.5 | Camera tested · LCD and EVF · optional ISO, AF and battery readouts |
| [DiMAGE Z2](z2-v1.0/README.md) | Z2 V1.0 / Core V1.5 · also supports C-720UZ V2.0 and C-2 V3.3 | Camera tested · use the rear LCD |
| [High ISO on the C-2](c2-v3.3/README.md) | C-2 V3.3 / Core V1.4.1 or V1.5 | Camera tested |
| [Extended ISO, manual focus and peaking](c720uz-v2.0/README.md) | C-720UZ V2.0 / Core V1.4, V1.4.1 or V1.5 | Camera tested · JPEG Quality experimental |
| [RAW+JPEG, white balance, BULB and Flash shortcuts](c720uz-v1.0/README.md) | C-720UZ V1.0 / Core V1.3.1 · also supports C-2 V3.2 | Camera tested |
| [Shared Core, film recipes and manual controls](core-v1.3/README.md) | C-2 V3.2 / Core V1.3 | Camera tested |
| [Live EXSGUI and RAW toggle](core-v1.3/README.md) | C-720UZ V0.2 / Core V1.3 | Camera tested |
| [One-shot RAW](c720uz-fw-v0.1/README.md) | C-720UZ V0.1 / no Core | Prerelease |
| [Custom white balance and AF Visualization](fw-v3.2-rc2-core-v1.2-rc2-b3/README.md) | V3.2-RC2 / V1.2-RC2-B3 | Prerelease · B3 verified offline |
| [Manual focus and experimental AF](fw-v3.2-rc1-core-v1.2-rc1/README.md) | V3.2-RC1 / V1.2-RC1 | Prerelease tested on the Olympus C-2 |
| [10-bit CMYG RAW and Exposure OSD](fw-v2.2-build1-core-v0.8/README.md) | V2.2 Build 1 / V0.8 | Camera tested on the Olympus C-2, RAW and JPEG verified |
| [Navigator](fw-v1.4.2-core-v0.2.2/README.md) | V1.4.2 / V0.2.2 | Camera-confirmed working, including corrected GUI buttons |
| [UP routing correction](fw-v1.3.1/README.md) | V1.3.1 / V0.1.1 | Camera tested |
| [First card Core](v0.1.1/loader/README.md) | V1.3 / V0.1.1 | Historical stable panel; UP reopening required a hold |

The original V0.1 RAM/NOR dumper remains under the repository's `release/`
folder and [its installation guide](../docs/INSTALL.md). It is separate from
the card-loaded navigator.
