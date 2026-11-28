@echo off
chcp 65001 >nul
:loop
set /p url="【4K 最高原画MP4】请粘贴视频链接并按回车: "
..\bin\yt-dlp.exe --no-playlist -f "bestvideo+bestaudio[ext=m4a]/bestvideo+bestaudio/best" --merge-output-format mp4 -P "..\downloads" "%url%"
echo.
echo ====== 下载完成，已保存至 downloads 文件夹！ ======
echo.
goto loop