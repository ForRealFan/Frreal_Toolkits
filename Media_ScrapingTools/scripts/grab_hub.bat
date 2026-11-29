@echo off
chcp 65001 >nul
title MediaGrab Launcher v1.1 - Frreal_Toolkits

:menu
cls
echo ================================================================
echo         MediaGrab Launcher v1.1 (多平台媒体抓取调度中枢)
echo ================================================================
echo   [1] 1080P 流畅剪辑版  (H.264 MP4 - NLE Editing Friendly)
echo   [2] 4K 最高原画版     (Best Quality MP4 Container)
echo   [3] Cookie 鉴权版     (Auth / Age-Restricted via cookies.txt)
echo   [0] 退出程序          (Exit)
echo ================================================================
echo.
set /p choice="请输入数字选择模式并按回车 (Select mode [0-3]): "

if "%choice%"=="1" goto mode_1080p
if "%choice%"=="2" goto mode_4k
if "%choice%"=="3" goto mode_auth
if "%choice%"=="0" exit

echo.
echo [错误 / Error] 无效选项，请输入 0 到 3 之间的数字！
timeout /t 2 >nul
goto menu

:mode_1080p
echo.
echo --- 当前模式：[1] 1080P 流畅剪辑版 ---
set /p url="请粘贴视频链接 (输入 b 返回主菜单): "
if /i "%url%"=="b" goto menu
..\bin\yt-dlp.exe --no-playlist -f "bestvideo[vcodec^=avc1]+bestaudio[ext=m4a]/bestvideo[ext=mp4]+bestaudio[ext=m4a]/best[ext=mp4]/best" --merge-output-format mp4 -P "..\downloads" "%url%"
echo.
echo ====== [完成] 1080P MP4 已保存至 downloads 文件夹！ ======
echo.
goto mode_1080p

:mode_4k
echo.
echo --- 当前模式：[2] 4K 最高原画版 ---
set /p url="请粘贴视频链接 (输入 b 返回主菜单): "
if /i "%url%"=="b" goto menu
..\bin\yt-dlp.exe --no-playlist -f "bestvideo+bestaudio[ext=m4a]/bestvideo+bestaudio/best" --merge-output-format mp4 -P "..\downloads" "%url%"
echo.
echo ====== [完成] 4K 原画 MP4 已保存至 downloads 文件夹！ ======
echo.
goto mode_4k

:mode_auth
echo.
echo --- 当前模式：[3] Cookie 鉴权限制版 ---
if not exist "..\bin\cookies.txt" (
    echo [警告 / Warning] 未在 bin 目录检测到 cookies.txt！请先导出并放入 bin 文件夹。
    echo.
)
set /p url="请粘贴视频链接 (输入 b 返回主菜单): "
if /i "%url%"=="b" goto menu
..\bin\yt-dlp.exe --no-playlist --cookies "..\bin\cookies.txt" -f "bestvideo[vcodec^=avc1]+bestaudio[ext=m4a]/bestvideo[ext=mp4]+bestaudio[ext=m4a]/best[ext=mp4]/best" --merge-output-format mp4 -P "..\downloads" "%url%"
echo.
echo ====== [完成] 鉴权内容已保存至 downloads 文件夹！ ======
echo.
goto mode_auth