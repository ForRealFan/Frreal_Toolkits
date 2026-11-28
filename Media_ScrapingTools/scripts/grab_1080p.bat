@echo off
chcp 65001 >nul
:loop
set /p url="【1080P 流畅MP4】请粘贴视频链接并按回车: "
..\bin\yt-dlp.exe --no-playlist -f "bestvideo[vcodec^=avc1]+bestaudio[ext=m4a]/bestvideo[ext=mp4]+bestaudio[ext=m4a]/best[ext=mp4]/best" --merge-output-format mp4 -P "..\downloads" "%url%"
echo.
echo ====== 下载完成，已保存至 downloads 文件夹！ ======
echo.
goto loop