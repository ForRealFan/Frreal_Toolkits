@echo off
chcp 65001 >nul
:loop
if not exist "..\bin\cookies.txt" (
    echo [提示] 未在 bin 目录检测到 cookies.txt！请先导出并放入 bin 文件夹。
    echo.
)
set /p url="【Cookie鉴权 MP4】请粘贴视频链接并按回车: "
..\bin\yt-dlp.exe --no-playlist --cookies "..\bin\cookies.txt" -f "bestvideo[vcodec^=avc1]+bestaudio[ext=m4a]/bestvideo[ext=mp4]+bestaudio[ext=m4a]/best[ext=mp4]/best" --merge-output-format mp4 -P "..\downloads" "%url%"
echo.
echo ====== 鉴权抓取完成，已保存至 downloads 文件夹！ ======
echo.
goto loop