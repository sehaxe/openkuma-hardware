# Turning a cheap 40 mm headphone into something that measures well

An honest ordering of what actually moves the result, with the numbers behind it.

## The four limits, in order of leverage

1. **The driver.** Its Fs, excursion, and THD set the ceiling. A driver with Fs
   at 110 Hz cannot produce 35 Hz at any useful level, no matter the enclosure.
2. **The seal and the pad.** Leakage costs 6 to 12 dB below 100 Hz and is the
   single most common reason a good design sounds thin.
3. **The enclosure volume and damping.** Back pressure raises distortion;
   internal reflections colour 2 to 6 kHz.
4. **EQ.** Fixes tonality, changes nothing about distortion, excursion, or
   dynamics.

Which is why the order of work is: measure, then driver, then seal, then
enclosure, then EQ.

## What each step is worth

| Step | Expected change | Cost |
|---|---|---|
| pad swap to a sealing hybrid | +6 to +10 dB below 100 Hz, less 2 kHz glare | $20 to 40 |
| driver with Fs 55 to 65 Hz | F3 from ~85 Hz to ~50 Hz | $5 to 15 each |
| cup volume +50 % | F3 −4 to −6 Hz, bass THD −2 to −3 dB | printed |
| damping behind the driver | 2 to 6 kHz resonances −2 to −5 dB | $10 |
| 10-band PEQ, per unit | tonality within ±2 dB of target | free, we have it |
| all of the above | a good $100 to 150 headphone | |

Nothing in that table turns a $5 driver into a $500 one. Excursion and THD stay
what they are.

## Measurement protocol

You cannot do this by ear, and guessing produces the same result as not doing it.

1. **Rig.** Calibrated mic plus a coupler is enough to start; a miniDSP EARS is
   the practical step up. Absolute SPL matters less than repeatability.
2. **Frequency response**, 20 Hz to 20 kHz, at 3 seating positions per cup, then
   average. A single seating is noise, not data.
3. **THD at 90 dB** at 40, 60, 100, 300 Hz. This tells you whether the driver is
   the limit before you spend a weekend on the enclosure.
4. **Impedance sweep.** A rise where the datasheet says Fs means the driver is
   what the seller claimed.
5. **Seal test:** measure once pressed, once relaxed. If the bass moves more than
   3 dB, the pad is the problem, not the tuning.

## The decision tree

```
THD at 90 dB, 50 Hz
  > 3 %   -> the driver is the limit. Swap drivers before anything else.
  1 to 3 % -> enclosure and sealing still matter. Do those, then re-measure.
  < 1 %   -> the driver is fine. Everything else is now worth doing.

Bass moves > 3 dB between pressed and relaxed
  -> pad and seal first, before any EQ.

Peaks above 4 kHz move with seating position
  -> front cavity and pad depth. Try a deeper pad before changing the cup.
```

## Target

Harman over-ear 2018 as the starting target, then per-unit correction with the
fitter we already have. It reaches 0.4 dB max error against a target, which is
far below the measurement repeatability of any cheap rig. The target is a
starting point, not a religion: ±3 dB of personal taste is normal and expected.

## What "acoustic monster" cannot mean

- 35 Hz at 100 dB from a driver with 1 mm excursion: arithmetic says no.
- Sub-bass without a seal: physics says no.
- Low distortion from a driver with a plastic diaphragm and a tiny motor: no
  amount of damping fixes a motor.

What it can mean: flat tonality within ±2 dB, bass that reaches 50 Hz, no
audible resonances, and a seal that holds. That is a genuinely good headphone,
and it is reachable with the parts in `BOM.md`.
