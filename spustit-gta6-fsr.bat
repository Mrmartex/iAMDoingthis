@echo off
rem Belobug rx9070xt (VIctory-7900XTX base + Belobug RDNA fixes), Series X profile with PC FidelityFX (FSR) to 4K,
rem v7900 safe settings; 1920x1080 in, 3840x2160 out (VICTORY_FSR_4K=performance).
cd /d "%~dp0"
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
set VICTORY_TEXTURE_ROOM_PERCENT=97
set VICTORY_PIPELINE_BOOK=1
rem FPS panel in the upper left corner (F3 shows/hides it).
set VICTORY_PANEL=1
set VICTORY_FSR_4K=performance
set VICTORY_FIDELITYFX_DIR=%USERPROFILE%\Desktop\FidelityFX-SDK\FidelityFX-SDK-2.4.0\Kits\FidelityFX\signedbin
rem Borderless full screen 40 s after the start (Alt+Enter freezes it).
start "" /min powershell -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -Command "Start-Sleep 40; & '%~dp0borderless.ps1'"
target\diag\victory.exe run "C:\Users\Hejna\Desktop\gta 6\GTA6.Xbox.v1.0.2.1\GTA6.Xbox.v1.0.2.1\game_scarlett_master.exe" --execute
pause
