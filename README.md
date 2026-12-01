# OpenKuma O1

A headphone designed from scratch, with every layer open: enclosure, electronics,
firmware, DSP, app, and the measurements that justify the tuning.

Not a mod of an existing pair and not a donor build. The only thing carried over
from earlier work is what we learned about tuning and about this class of
hardware.

## What "fully open" means here

| Layer | Format | Licence |
|---|---|---|
| enclosure | OpenSCAD, parametric | CERN-OHL-S |
| PCB | KiCad | CERN-OHL-S |
| firmware | C | GPL-3.0 |
| DSP and protocol | C, Rust | GPL-3.0 / MIT |
| app | Rust (GPUI) | GPL-3.0 |
| measurements | CSV + scripts | CC-BY-4.0 |

Every part on the BOM is a documented, buyable component. No vendor blob is
required to build a working unit.

## The one honest compromise

Bluetooth Classic audio (A2DP) is only implemented in silicon whose SDK is
closed: JieLi, BES, Airoha, Qualcomm. The open-SDK chips that can receive A2DP
today are Espressif's ESP32 family, and they pay for it in current draw.

See `docs/SOC.md` for the numbers behind choosing ESP32 for O1.

## Status

```
enclosure   parametric model renders, cavity 124 ml, 82.8 mm outer
soc         chosen, see docs/SOC.md
pcb         not started
firmware    DSP and settings core exist from earlier work
app         exists, needs the USB HID transport
```

## Build

```
openscad -D 'part="shell"'  -o out/shell.stl  hardware/enclosure/cup.scad
openscad -D 'part="baffle"' -o out/baffle.stl hardware/enclosure/cup.scad
```
