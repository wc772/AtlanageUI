@echo off
setlocal
pushd "%~dp0" || exit /b 1
if /i "%~1"=="--test" goto test
start "" "AtlanageUI\Atlanage UI.exe"
goto end
:test
"AtlanageUI\suite.exe"
:end
set "result=%errorlevel%"
popd
exit /b %result%
