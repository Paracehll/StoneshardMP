@echo off
setlocal enabledelayedexpansion

rem ===== Config =====
set "TARGET=D:\Steam\steamapps\common\Stoneshard\mods\StoneshardMP"
set "SRC=%~dp0"

set "DIRS=Features lib Localization Memory Net"
set "FILES=mod.json MpSettings.cs MultiplayerMod.cs ServerSettings.cs"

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

echo.
echo Done.
pause
endlocal
