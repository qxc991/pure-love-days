@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo.
echo   晴雨之间 · Between Sun and Rain
echo   ---------------------------------
echo   正在启动本地服务 http://127.0.0.1:8123/
echo   关闭这个窗口就会停止服务。
echo.
start "" http://127.0.0.1:8123/
python -m http.server 8123 --bind 127.0.0.1
if errorlevel 1 (
  echo.
  echo   没有找到 python，改用 node：
  npx --yes http-server -p 8123 -a 127.0.0.1
)
pause
