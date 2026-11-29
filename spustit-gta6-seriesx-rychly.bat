@echo off
rem Belobug rx9070xt (VIctory-7900XTX base + Belobug RDNA fixes), Series S profile,
rem v7900 safe settings: faces drawn, ~16.8 fps median, p90 82 ms (2026-11-26).
rem 2026-11-26 night: fast build (target\fast: fat LTO, Zen 4 native) 16.8 -> 18.3 fps;
rem renderer ports 6+7 (PORT_GUARD, PORT_JOURNAL) about -3 ms a frame more.
rem 2026-11-27 05:00: target\play = fast without the diagnostics feature: 25.3 -> 26.7 fps median, p90 41 ms (run p_play).
cd /d "%~dp0"
rem Set this to your own game_scarlett_master.exe (nothing from the game is in this repo).
if not defined GAME_EXE set GAME_EXE=C:\path\to\game_scarlett_master.exe
set VICTORY_CACHE_DIR=%USERPROFILE%\Desktop\belobug-rx-cache
set VICTORY_TEXTURE_NO_WAIT=1
set VICTORY_RELAY=2
set VICTORY_WIDE_BACK=1
set VICTORY_CARD_REHASH_RUNS=1
set VICTORY_JOIN_COPIES=1
set VICTORY_INDIRECT_WINDOW=1
set VICTORY_RELAY_COPY=1
set VICTORY_CARD_STEPS=2
set VICTORY_INDIRECT_BATCH=2
set VICTORY_MAP_THREADS=1
set VICTORY_TITLE_PRIORITIES=0
set VICTORY_CARD_AWAKE=1
set VICTORY_SHOW_AFTER=1
set VICTORY_AMBIENT=0.8
set VICTORY_D3D12_DRED=light
set VICTORY_SKIP_PIPELINES=none
set VICTORY_UNDER_WIDE=0
set VICTORY_LAND_ECHO=0
set VICTORY_PORT_CONSTANTS=1
set VICTORY_PORT_GUARD=1
set VICTORY_PORT_JOURNAL=1
rem Port 6's planning beside the submitting thread: +2.7 ms a frame with THIN here (run n_few).
set VICTORY_PORT_GUARD_PLAN=0
rem Renderer port 5 (constant buffers read in place): 24.3 -> 24.9 fps, picture unchanged (run n_cbv).
set VICTORY_PORT_CBV=1
rem Memory budgets for a 32 GB PC (about 1.3 GB less committed, same fps, run n_res); dialogue audio refill.
set VICTORY_RESIDENCY=1
set VICTORY_XMA_REFILL=1
rem From kitty-core/Kitty6 (ported): a 21 MB unwatched buffer sends only changed dwords, -1.1 ms (run m_unw).
set VICTORY_UNWATCHED_CHANGED=1
rem From klbf-lab (ported): quiet memory asked about once a frame, -0.4 to -1.0 ms (run m_quiet).
set VICTORY_ASK_QUIET=8
rem List calls written down on the title's threads, translated by ours: 18.3 -> 20.4 fps (run f_thin), faces drawn.
set VICTORY_THIN=1
rem From cool_fox: the title's own frame pacing not held to 30 fps, small buffers on the card too:
rem 21.2 -> 23.7 fps median, p90 44 ms (run f_po, 2026-11-27).
set VICTORY_FRAME_INTERVAL_MS=16.667
set VICTORY_CARD_BUFFERS_MIN_KB=64
rem A/B in f_po: barriers joined -1.0 ms, our submitting thread at the highest priority -0.7 ms.
set VICTORY_JOIN_BARRIERS=1
set VICTORY_SUBMIT_PRIORITY=2
set VICTORY_TEXTURE_ROOM_PERCENT=97
set VICTORY_PIPELINE_BOOK=1
rem FPS panel in the upper left corner (F3 shows/hides it).
rem 2026-11-28 TEST: textures told again after our and the kernel's writes (blinking fix, on by default in playfix),
rem bigger indirect budget (objects blinking in and out), page mappings on our thread (VICTORY_MAP_ASYNC).
set VICTORY_INDIRECT_BUDGET_SHIFT=30
rem set VICTORY_MAP_ASYNC=1 (slower in walking A/B)
rem SERIES X: the title draws to 1080p itself, its FSR answered by PC FidelityFX FSR 4.1.2.
set VICTORY_OUTPUT=1920x1080
set VICTORY_HOST_FFX=1
set VICTORY_FIDELITYFX_DIR=%USERPROFILE%\Desktop\FidelityFX-SDK\FidelityFX-SDK-2.4.0\Kits\FidelityFX\signedbin
rem 2026-11-28 evening, Series X walking A/B (runs xa/xc): the stand-in's leftovers bounded (brown blocks), the air bounded (brown veil),
rem no sudden light jumps: 17.9-19.0 -> 19.5-20.6 fps median, time under 20 fps 74-83% -> 44-64%.
set VICTORY_AMBIENT_AIR=1
set VICTORY_AMBIENT_SETTLE=400,0,1.5
set VICTORY_AMBIENT_MOST=1.5
set VICTORY_AMBIENT_CAP=4
set VICTORY_AMBIENT_TINT=0.15
rem 2026-11-29 (Series X, cutscenes and dialogues): windows in the card's memory through the BAR, free RAM 3.4 -> 6 GB,
rem fewer paging stalls; readers of title memory let in before each remapping (VICTORY_FAIR_MAPPING, on in playfair):
rem worst frame 1.7 s -> 0.26-0.35 s, frames over 200 ms 5-14% -> 0.7-1.2% of the time, 1% low 3-5 -> 8-9 fps.
set VICTORY_WINDOWS_BAR_MB=6144
set VICTORY_WINDOWS_BAR_PERCENT=95
set VICTORY_PANEL=1
rem Only warnings in the console (about 75 info lines a second otherwise; the panel shows the numbers).
set VICTORY_LOG=warn,victory_gpu::ambient=info
rem Borderless full screen 40 s after the start (Alt+Enter freezes it).
start "" /min powershell -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -Command "Start-Sleep 40; & '%~dp0borderless.ps1'"
target\playfair\victory.exe run --console series-x "%GAME_EXE%" --execute 2> "%~dp0seriesx-rychly.log"
pause





