# Tests and measurements (Ryzen 5 7600, RX 7800 XT, 32 GB RAM)

All numbers come from my PC. Single runs vary by ±1 fps, so variants are compared A/B within one run.

## 2026-11-29 (today) – Series X

### Night: memory leak fix verification (fillers fix)
- 25 minutes of play (build `playx`): private memory stayed **flat at 28.0–28.2 GB** for the whole run (before the fix it grew past 33 GB, about +4 GB/h).
- Median 19.2 fps, 69% of time under 20 fps while walking. Only ~2.8 GB of RAM free → 1,100–2,100 page faults per frame = the main remaining limit.

### Morning: memory knobs
| Variant | fps (median) | time < 20 fps | note |
|---|---|---|---|
| X base | 18.0 | 80% | |
| WINDOW_BUDGET_MB=2048 | 19.0 | 68% | private unchanged at 28.0 GB |
| +768 + OUTPUT=1664x936 | 16.1 | – | heavier route (9.4k draws) |

Memory categories after the fix: descriptor views 19 MB (was 3.4 GB), Rust heap 1.9 GB (was 5.5), window copies 4.0 GB, title-fill textures 5.9 GB, texture pool 6.7 GB. On a 32 GB PC, Series X is RAM-bound.

### ~10:40: fixed save
The game autosaved during benches, so the start point drifted (7k → 9.5k draws). The same save is now restored before every run.
- base 23.9 fps / 40% < 20
- WORKING_SET_GB=14 + WINDOW_BUDGET: 25.0 / 46%, worse in the second half → **rejected**
- fps tracks free RAM directly (0.6 GB free → 7 fps).

### Day: cutscene hitches → **VICTORY_FAIR_MAPPING** (build `playfair`)
The 0.3–1.7 s hitches came from the relay waiting on the MAPPING read lock while the title's mapping retook the write lock back-to-back. The fix lets readers in first (up to 2 ms).
| | before | after |
|---|---|---|
| worst frame | 1.7 s | 0.26–0.35 s |
| frames > 200 ms | 5–14% | 0.7–1.2% |
| 1% low | 3–5 fps | 8–9 fps |

**VICTORY_WINDOWS_BAR_MB=6144 + VICTORY_WINDOWS_BAR_PERCENT=95**: free RAM 3.4 → 6 GB, faces verified OK.

The median stays at ~25 fps with ~28% of time < 20 fps (frame ≈ 33 ms + 3.5 ms per 1k draws; the CPU is saturated).

No gain: OUTPUT 1664x936 + FFX 3.1, MAP_THREADS=8, EARLY_TEXTURES_MS=3, TEXTURE_ROOM 85 (worse), High process priority.
Removed: read-back buffer pool (suspected of the mosaic on Lucia's face).

## Earlier (2026-11-26 to 28) – summary
- Series S: `fast` profile (fat LTO, target-cpu=native) 16.8 → 18.3 fps; PORT_GUARD/JOURNAL −3.5 ms; THIN 20.4 fps; FRAME_INTERVAL 16.667 + CARD_BUFFERS_MIN_KB=64 23.7 fps; `play` without diagnostics + ASK_QUIET 26.5–26.7 fps median (standing).
- Walking: ~25.5 fps, 18–36% of time < 20 fps (8k draws vs 2k).
- Series X ambient fixes (AIR, SETTLE, MOST, CAP, TINT): 17.9–19.0 → 19.5–20.6 fps.
- Memory leak: descriptor.rs interned view "shapes" containing garbage filler words, about +4 GB/h → fixed with `without_fillers()`.
- Native DualSense/DS4 support in gameinput.rs.
