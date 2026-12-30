# Konica Minolta DiMAGE Z2 V1.1 and EXSpark Core V1.5

**EXSpark now works in the electronic viewfinder as well as on the rear LCD.** Open the menu, change ISO with the Flash button and watch the live meter respond in manual mode. V1.1 fixes the frozen ISO readout and restores EXSpark controls after switching displays.

[Download the Z2 card ZIP](https://github.com/FamousMaslina/EXSpark/releases/download/z2-fw-v1.1/EXSpark-Z2-V1.1-Core-V1.5.zip) · [Installation](https://github.com/FamousMaslina/EXSpark/blob/z2-fw-v1.1/versions/z2-v1.1/INSTALL.md) · [Menu and AF label guide](https://github.com/FamousMaslina/EXSpark/blob/z2-fw-v1.1/versions/z2-v1.1/README.md#autofocus-labels)

## Choose what stays on screen

Press **OK**, then **Right** twice to open **Display**. Each readout has its own switch.

- **ISO OSD** starts on. Hide the ISO value while keeping your fixed sensitivity or extended Auto ISO limits.
- **AF OSD** starts off. See whether the camera accepted a passive distance estimate, rejected it, scanned or tried again. Use the camera’s focus signal to check for a lock.
- **BAT LEVEL** starts off. See seven levels from 100 down to 2, including four steps that share the same stock icon. These are approximate readings, without voltage calibration.
- **M EV METER** remains available in thirds of a stop, up to ±3 EV.

The viewfinder fix and new controls were tested on a DiMAGE Z2. V1.1 keeps 12-bit Bayer RAW, RAW+JPEG, optional RAW exposure metadata, Quick ISO and 13 fixed sensitivities from ISO 50 to 800.

## Installation and compatibility

**FIRMWARE.BIN is for the Konica Minolta DiMAGE Z2 based on SX745 1.02 only.** Check the model, base firmware and power supply before installing. Back up your card first. A failed or interrupted update can leave the camera unusable. Recovery remains unproven.

Already using Z2 V1.0 and Core V1.5? Replace only `FIRMWARE/FIRMWARE.BIN` and follow the installation guide. Keep both existing Z2PREF files. The defaults in the ZIP are for a fresh setup.

Core V1.5 is unchanged. The same Core also works with Olympus C-720 Ultra Zoom V2.0 and C-2 / D-230 V3.3. Each model requires its own firmware.

## Downloads and SHA-256

| File | SHA-256 |
| --- | --- |
| [EXSpark-Z2-V1.1-Core-V1.5.zip](https://github.com/FamousMaslina/EXSpark/releases/download/z2-fw-v1.1/EXSpark-Z2-V1.1-Core-V1.5.zip) | `f4f940d36f3fd0ae3bbbc4493a6147b57e0e699427ad9049295969bb3c04aa5b` |
| [FIRMWARE.BIN · DiMAGE Z2 V1.1](https://github.com/FamousMaslina/EXSpark/releases/download/z2-fw-v1.1/FIRMWARE.BIN) | `a893e69f501c283d35010ee1cf311353af51fed984e9e150ffdaec2b8a9ad177` |
| [CORE.BIN · V1.5](https://github.com/FamousMaslina/EXSpark/releases/download/z2-fw-v1.1/CORE.BIN) | `b9964a22d59fdbac9dc0527517d62547e2797c8658210d14aa625369d57ab433` |
