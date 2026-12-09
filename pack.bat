@echo off
setlocal enabledelayedexpansion

rem ===== Config =====
rem Pack the mod for sharing: deploy.bat first (its copy in <game>\mods\StoneshardMP is what the game loads), then
rem that StoneshardMP folder zipped as MP-<version>-<build>.zip into the same directory as the StoneshardMP folder
rem (<game>\mods) - the version from mod.json, the build number git counts (the same one deploy.bat stamps into
rem build.txt). A game folder argument goes to deploy.bat:
rem pack.bat "D:\Games\StoneShard"
set "SRC=%~dp0"
rem The project folder without its trailing \ : "E:\...\" would end in \" - git would read that quote as escaped.
set "ROOT=%SRC:~0,-1%"

rem ===== Find the game =====
rem Like deploy.bat: Steam's own path from the registry (HKCU, then HKLM), then every library Steam knows from
rem steamapps\libraryfolders.vdf - the first holding steamapps\common\StoneShard\StoneShard.exe. An argument wins.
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
    echo         The folder can be given by hand: pack.bat "D:\Games\StoneShard"
    pause
    exit /b 1
)
set "MODFOLDER=!GAME!\mods\StoneshardMP"
rem The zip goes next to the StoneshardMP folder: <game>\mods
set "OUT=!GAME!\mods"

rem ===== Deploy =====
rem Step 1: deploy.bat copies the mod there and stamps its build number.
rem NOPAUSE: deploy.bat then does not pause or print "Done" - the run goes on to the zip below.
set "NOPAUSE=1"
call "%SRC%deploy.bat" "%~1"
set "DEPLOYERR=!errorlevel!"
set "NOPAUSE="
if not "!DEPLOYERR!"=="0" (
    echo [ERROR] deploy.bat failed.
    pause
    exit /b 1
)
for %%F in ("mod.json" "MultiplayerMod.cs" "lib\LiteNetLib.dll") do (
    if not exist "%MODFOLDER%\%%~F" (
        echo [ERROR] The deployed mod is incomplete: no %%~F in %MODFOLDER%
        pause
        exit /b 1
    )
)

rem ===== Version =====
rem mod.json's "version" - the zip name's version part.
set "VERSION="
for /f "tokens=2 delims=:, " %%V in ('findstr /l /c:"\"version\"" "%SRC%mod.json"') do set "VERSION=%%V"
set "VERSION=!VERSION:"=!"
if not defined VERSION (
    echo [ERROR] mod.json has no "version" to name the zip with.
    pause
    exit /b 1
)

rem ===== Build number =====
rem The same one deploy.bat stamps: git's count of commits - or, without git, the deployed mod's build.txt.
set "BUILD="
for /f %%N in ('git -C "%ROOT%" rev-list --count HEAD 2^>nul') do set "BUILD=%%N"
if not defined BUILD if exist "%MODFOLDER%\build.txt" for /f "usebackq" %%N in ("%MODFOLDER%\build.txt") do set "BUILD=%%N"
if not defined BUILD (
    echo [ERROR] No build number: git not found or not a repository, and no build.txt to read it from.
    pause
    exit /b 1
)

rem ===== Zip =====
rem Step 2: the StoneshardMP folder as it is deployed - extracting the zip into StoneShard\mods installs it.
set "ZIP=!OUT!\StoneshardMP-v!VERSION!.!BUILD!.zip"
if exist "!ZIP!" del /f /q "!ZIP!"
rem The paths travel by environment variable: quotes and apostrophes in them survive.
set "PACKFROM=!MODFOLDER!"
set "PACKTO=!ZIP!"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Compress-Archive -Path $env:PACKFROM -DestinationPath $env:PACKTO"
set "PACKFROM="
set "PACKTO="
if errorlevel 1 (
    echo [ERROR] Zipping failed.
    pause
    exit /b 1
)

echo.
echo Packaged: !ZIP!
echo.
endlocal