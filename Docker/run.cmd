@echo off
setlocal
if not defined PORT set "PORT=8080"
pushd "%~dp0portfolio" || exit /b 1
call flutter build web --release --no-web-resources-cdn --base-href / --output "%~dp0dist"
if errorlevel 1 (
    popd
    exit /b 1
)
popd
docker compose -f "%~dp0compose.yaml" up --build -d --wait || exit /b 1
echo http://localhost:%PORT%
