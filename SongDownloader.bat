@echo off
setlocal
title YouTube Downloader

set "OUT=%USERPROFILE%\Downloads"
yt-dlp -U

:url
echo.
set "URL="
set /p "URL=Paste YouTube link: "
if "%URL%"=="" goto url

:type
echo.
echo 1 - Audio only      (mp3)
echo 2 - Audio and video (mp4)
set "TYPE="
echo.
set /p "TYPE=Choose 1 or 2: "
if "%TYPE%"=="1" goto audio
if "%TYPE%"=="2" goto quality
echo Not a valid choice.
goto type

:audio
echo.
echo Downloading Audio
echo.
yt-dlp -P "%OUT%" -x --audio-format mp3 --audio-quality 0 "%URL%"
goto done

:quality
echo.
echo Select video quality:
echo 1 - Max
echo 2 - Mid
echo 3 - Low
echo.
set "Q="
set /p "Q=Choose 1, 2 or 3: "
if "%Q%"=="1" goto max
if "%Q%"=="2" goto mid
if "%Q%"=="3" goto low
echo Not a valid choice.
goto quality

:max
echo.
echo Downloading Max Quality
echo.
yt-dlp -P "%OUT%" -S "res:1080,vcodec:h264" -f "bv*+ba/b" --merge-output-format mp4 "%URL%"
goto done

:mid
echo.
echo Downloading Mid Quality
echo.
yt-dlp -P "%OUT%" -S "res:720" -f "bv*+ba/b" --recode-video mp4 --postprocessor-args "VideoConvertor:-c:v libx264 -crf 23 -preset veryfast -c:a copy" "%URL%"
goto done

:low
echo.
echo Downloading Low Quality
echo.
yt-dlp -P "%OUT%" -S "res:480" -f "bv*+ba/b" --recode-video mp4 --postprocessor-args "VideoConvertor:-c:v libx264 -crf 30 -preset veryfast -c:a copy" "%URL%"
goto done

:done
echo.
echo Saved to %OUT%
pause
