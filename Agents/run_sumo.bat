@echo off
REM Simple script to run SUMO from Agents directory
echo Starting SUMO GUI...
echo Current directory: %CD%
echo Config file: double.sumocfg
echo.
echo Click Start button to begin vehicle flow!
echo.

REM Try sumo-gui from PATH first
sumo-gui -c double.sumocfg 2>nul
if errorlevel 1 (
    REM Try common installation paths
    if exist "C:\Program Files (x86)\Eclipse\Sumo\bin\sumo-gui.exe" (
        "C:\Program Files (x86)\Eclipse\Sumo\bin\sumo-gui.exe" -c double.sumocfg
    ) else if exist "C:\Program Files\Eclipse\Sumo\bin\sumo-gui.exe" (
        "C:\Program Files\Eclipse\Sumo\bin\sumo-gui.exe" -c double.sumocfg
    ) else (
        echo ERROR: Could not find SUMO
        echo Please install SUMO or add to PATH
        pause
    )
)
