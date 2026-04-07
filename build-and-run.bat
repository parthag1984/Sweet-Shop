@echo off
cd /d D:\sweet-shop-management
echo Building project...
call gradlew.bat clean bootJar -x test --no-daemon > build-output.log 2>&1
echo Build exit code: %ERRORLEVEL% >> build-output.log
echo Done building.
if %ERRORLEVEL% EQU 0 (
    echo Starting application...
    "C:\LMS_Softwarre\openlogic-openjdk-11.0.17+8-windows-x64\bin\java.exe" -jar build\libs\sweet-shop-management-1.0.0.jar > app-run.log 2>&1
) else (
    echo BUILD FAILED - check build-output.log
)

