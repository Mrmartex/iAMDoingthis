# Testy a měření (Ryzen 5 7600, RX 7800 XT, 32 GB RAM)

Všechna čísla jsou z mého PC. Jednotlivé běhy se liší o ±1 fps, proto se porovnává A/B v rámci jednoho běhu.

## 2026-11-29 (dnes) – Series X

### Noc: ověření opravy úniku paměti (fillers fix)
- 25 minut hraní (build `playx`): soukromá paměť zůstala **28,0–28,2 GB** po celý běh (před opravou rostla na 33 GB a dál, asi +4 GB/h).
- Medián 19,2 fps, 69 % času pod 20 fps při chůzi. Volné RAM jen ~2,8 GB → 1100–2100 page faultů na snímek = hlavní limit.

### Ráno: paměťové knoby
| Varianta | fps (medián) | čas < 20 fps | pozn. |
|---|---|---|---|
| základ X | 18,0 | 80 % | |
| WINDOW_BUDGET_MB=2048 | 19,0 | 68 % | private beze změny 28,0 GB |
| +768 + OUTPUT=1664x936 | 16,1 | – | těžší trasa (9,4k draw) |

Kategorie paměti po opravě: descriptor views 19 MB (dříve 3,4 GB), rust heap 1,9 GB (dříve 5,5), window copies 4,0 GB, textury title-fill 5,9 GB, texture pool 6,7 GB. Na 32 GB PC je Series X omezená RAM.

### ~10:40: pevný save
Hra při testech autosavovala a výchozí bod se posouval (7k → 9,5k draw). Před každým během se proto obnovuje stejný save.
- základ 23,9 fps / 40 % < 20
- WORKING_SET_GB=14 + WINDOW_BUDGET: 25,0 / 46 %, horší ve 2. polovině → **zamítnuto**
- fps přímo sleduje volnou RAM (0,6 GB volno → 7 fps).

### Den: záseky v cutscénách → **VICTORY_FAIR_MAPPING** (build `playfair`)
Záseky 0,3–1,7 s vznikaly tak, že relay čekal na čtecí zámek MAPPING, zatímco mapování titulu zámek pořád znovu bralo. Oprava pouští čtenáře napřed (až 2 ms).
| | před | po |
|---|---|---|
| nejhorší snímek | 1,7 s | 0,26–0,35 s |
| snímky > 200 ms | 5–14 % | 0,7–1,2 % |
| 1% low | 3–5 fps | 8–9 fps |

**VICTORY_WINDOWS_BAR_MB=6144 + VICTORY_WINDOWS_BAR_PERCENT=95**: volná RAM 3,4 → 6 GB, obličeje ověřené jako OK.

Medián zůstává ~25 fps a ~28 % času < 20 fps (snímek ≈ 33 ms + 3,5 ms na 1k draw, CPU je na maximu).

Bez zisku: OUTPUT 1664x936 + FFX 3.1, MAP_THREADS=8, EARLY_TEXTURES_MS=3, TEXTURE_ROOM 85 (horší), High priorita procesu.
Odstraněno: read-back buffer pool (podezření na mozaiku na obličeji Lucie).

## Starší (2026-11-26 až 28) – stručně
- Series S: `fast` profil (fat LTO, target-cpu=native) 16,8 → 18,3; PORT_GUARD/JOURNAL −3,5 ms; THIN 20,4; FRAME_INTERVAL 16,667 + CARD_BUFFERS_MIN_KB=64 23,7; `play` bez diagnostiky + ASK_QUIET 26,5–26,7 fps medián (ve stoje).
- Při chůzi ~25,5 fps, 18–36 % času < 20 fps (8k draw vs 2k).
- Series X ambient opravy (AIR, SETTLE, MOST, CAP, TINT): 17,9–19,0 → 19,5–20,6 fps.
- Únik paměti: descriptor.rs internoval „tvary“ view s náhodnými filler slovy, asi +4 GB/h → oprava `without_fillers()`.
- Nativní DualSense/DS4 v gameinput.rs.
