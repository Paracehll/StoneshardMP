@echo off
setlocal enabledelayedexpansion

rem ===== Config =====
rem The mod deploys into <game>\mods\StoneshardMP. The game's folder is found on its own (next section) - or
rem given by hand: deploy.bat "D:\Games\Stoneshard"
rem When called from pack.bat (NOPAUSE=1) it neither pauses nor says "Done" - pack.bat carries on with the zip.
set "SRC=%~dp0"

set "DIRS=Features lib Localization Memory Net"
set "FILES=mod.json MpSettings.cs MultiplayerMod.cs ServerSettings.cs"

rem ===== Find the game =====
rem Stoneshard's folder, auto-found: Steam's own path from the registry (HKCU, then HKLM), then every library
rem Steam knows from steamapps\libraryfolders.vdf ("path" lines, \\ doubled in the file) - the first holding
rem steamapps\common\StoneShard\StoneShard.exe. An argument wins over all of it.
set "GAME=%~1"
if not defined GAME (
    set "STEAM="
    for /f "tokens=2*" %%A in ('reg query "HKCU\Software\Valve\Steam" /v SteamPath 2^>nul') do set "STEAM=%%B"
    if not defined STEAM for /f "tokens=2*" %%A in ('reg query "HKLM\SOFTWARE\WOW6432Node\Valve\Steam" /v InstallPath 2^>nul') do set "STEAM=%%B"
    if defined STEAM (
        rem The registry path comes with / for \.
        set "STEAM=!STEAM:/=\!"
        if exist "!STEAM!\steamapps\common\StoneShard\StoneShard.exe" set "GAME=!STEAM!\steamapps\common\StoneShard"
    )
)
if not defined GAME if defined STEAM if exist "!STEAM!\steamapps\libraryfolders.vdf" (
    for /f "usebackq delims=" %%L in (`findstr /l /c:"\"path\"" "!STEAM!\steamapps\libraryfolders.vdf"`) do (
        if not defined GAME (
            set "LIB=%%L"
            set "LIB=!LIB:*path=!"
            set "LIB=!LIB:"=!"
            for /f "tokens=* delims=	 " %%T in ("!LIB!") do set "LIB=%%T"
            set "LIB=!LIB:\\=\!"
            if exist "!LIB!\steamapps\common\StoneShard\StoneShard.exe" set "GAME=!LIB!\steamapps\common\StoneShard"
        )
    )
)
if not defined GAME (
    echo [ERROR] Stoneshard not found: Steam is not in the registry, or the game in none of its libraries.
    echo         The folder can be given by hand: deploy.bat "D:\Games\StoneShard"
    if not defined NOPAUSE pause
    exit /b 1
)
echo Game folder: !GAME!
set "TARGET=!GAME!\mods\StoneshardMP"

rem ===== Prepare target =====
if not exist "%TARGET%" (
    mkdir "%TARGET%"
) else (
    echo Clearing target: %TARGET%
    for /d %%D in ("%TARGET%\*") do rd /s /q "%%D"
    del /f /q "%TARGET%\*" >nul 2>&1
)

rem ===== Copy folders =====
for %%D in (%DIRS%) do (
    if exist "%SRC%%%D\" (
        echo Copying folder: %%D
        robocopy "%SRC%%%D" "%TARGET%\%%D" /E /NFL /NDL /NJH /NJS /NP >nul
        if errorlevel 8 (
            echo [ERROR] Failed to copy folder: %%D
            if not defined NOPAUSE pause
            exit /b 1
        )
    ) else (
        echo [WARN] Folder not found: %%D
    )
)

rem ===== Copy files =====
for %%F in (%FILES%) do (
    if exist "%SRC%%%F" (
        echo Copying file: %%F
        copy /y "%SRC%%%F" "%TARGET%\" >nul
    ) else (
        echo [WARN] File not found: %%F
    )
)

rem ===== Build number =====
rem The current commit's number in this repository, written into the deployed mod (build.txt): the version line on
rem the main menu shows it ("StoneshardMP 0.6.1 build N") - which deployed copy this is. Without git, skipped.
set "BUILD="
for /f %%N in ('git rev-list --count HEAD 2^>nul') do set "BUILD=%%N"
if defined BUILD (
    echo Stamping build number: !BUILD!
    > "%TARGET%\build.txt" echo !BUILD!
) else (
    echo [WARN] No build number stamped: git not found or not a repository
)

if not defined NOPAUSE (
    echo.
    echo Done.
    pause
)
endlocal
rem Explicit success: no stale errorlevel (robocopy's 1 = "copied") leaks to the caller.
exit /b 0