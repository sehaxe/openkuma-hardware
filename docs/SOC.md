# Choosing the radio

The requirement is a headphone that works with any phone, runs open firmware, and
that we can actually build. Bluetooth Classic A2DP is the constraint that decides
everything.

## Candidates

| SoC | A2DP sink | SDK | Streaming current | Battery at 1200 mAh |
|---|---|---|---|---|
| ESP32 (WROOM-32) | yes, ESP-IDF example | Apache-2.0, open | 90 to 150 mA | 8 to 13 h |
| nRF5340 | no, LE Audio only | Zephyr, open | 6 to 12 mA | 100 h+ |
| JieLi AC701N | yes | closed, prebuilt libs | 8 to 15 mA | 80 h+ |
| BES2700 | yes, with ANC | closed | 8 to 12 mA | 100 h+ |

## Decision

**ESP32 for O1 v1.** It is the only part that is simultaneously open, buyable in
ones, documented, and able to receive A2DP from any phone made in the last
decade. The cost is battery life, and that is stated up front rather than hidden.

## The consequences, named

1. Battery life lands around 8 to 13 hours, not 40. A 1200 mAh pouch is the
   target, and idle states get real attention.
2. No hardware ANC. The chip has no ANC block, so ambient mode is a software
   experiment at best, and honest ANC is out of scope for v1.
3. Audio quality depends on the external DAC, not the SoC. I2S into a PCM5102A
   removes the ESP32's own converter from the path entirely.
4. LE Audio is the upgrade path: nRF5340 with Zephyr, once phones in the house
   support it. The enclosure and the DSP layer are unaffected by that swap.

## Audio path

```
phone --A2DP--> ESP32 --I2S--> PCM5102A --> TPA6132A2 --> 32 ohm driver
                                    |
                            INMP441 mic (ambient, software only)
```

The DSP runs on the ESP32 before the DAC: 10-band PEQ, preamp, limiter,
crossfeed, loudness. That code already exists and is measured.
