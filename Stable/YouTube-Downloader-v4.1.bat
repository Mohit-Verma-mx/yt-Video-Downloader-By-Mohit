
@echo off
setlocal EnableExtensions
chcp 65001 >nul
title MOHIT TERMINAL - CYBER DOWNLOADER V4.1
color 0B
mode con: cols=90 lines=32

:: ==========================================================
:: MOHIT YOUTUBE DOWNLOADER V4.1
:: Copyright (c) 2026 Mohit Verma
:: Original project code by Mohit Verma
:: Third-party tools retain their respective licenses.
:: ==========================================================

set "VERSION=4.1"
set "DOWNLOAD_DIR=%USERPROFILE%\Downloads\Mohit YouTube Downloads"
set "ARCHIVE=%DOWNLOAD_DIR%\downloaded.txt"
set "JS="
set "RETRY=--retries 10 --fragment-retries 10 --extractor-retries 5"
set "FORMAT="

if not exist "%DOWNLOAD_DIR%" mkdir "%DOWNLOAD_DIR%"

where yt-dlp >nul 2>&1
if errorlevel 1 (
    cls
    echo.
    echo [ERROR] yt-dlp is not installed or not in PATH.
    echo Install using:
    echo py -m pip install -U "yt-dlp[default]"
    echo.
    pause
    exit /b 1
)

where deno >nul 2>&1
if not errorlevel 1 set "JS=--js-runtimes deno"

:MENU
cls
echo.
echo  ==========================================================
echo.
echo                 MOHIT TERMINAL
echo                   CYBER EDITION
echo.
echo               YOUTUBE DOWNLOADER V%VERSION%
echo.
echo  ==========================================================
echo.
echo       [ SYSTEM STATUS ]
where yt-dlp >nul 2>&1
if errorlevel 1 (echo       YT-DLP  : NOT FOUND) else (echo       YT-DLP  : READY)

where deno >nul 2>&1
if errorlevel 1 (echo       DENO    : NOT FOUND - JS RUNTIME OPTIONAL) else (echo       DENO    : READY)

where ffmpeg >nul 2>&1
if errorlevel 1 (echo       FFMPEG  : NOT FOUND) else (echo       FFMPEG  : READY)

echo.
echo  ----------------------------------------------------------
echo.
echo                  DOWNLOAD CENTER
echo.
echo       [01] SINGLE VIDEO DOWNLOAD
echo.
echo       [02] FULL PLAYLIST DOWNLOAD
echo.
echo       [03] AUDIO MP3 DOWNLOAD
echo.
echo       [04] EXPLORE VIDEO FORMATS
echo.
echo       [05] DOWNLOAD HISTORY
echo.
echo       [06] UPDATE YT-DLP
echo.
echo       [07] OPEN DOWNLOAD FOLDER
echo.
echo       [08] SYSTEM DIAGNOSTICS
echo.
echo       [09] EXIT TERMINAL
echo.
echo  ----------------------------------------------------------
echo       STORAGE: %DOWNLOAD_DIR%
echo  ==========================================================
echo.

set "OPTION="
set /p "OPTION=  SELECT OPTION: "

if "%OPTION%"=="1" goto SINGLE
if "%OPTION%"=="2" goto PLAYLIST
if "%OPTION%"=="3" goto AUDIO
if "%OPTION%"=="4" goto FORMATS
if "%OPTION%"=="5" goto HISTORY
if "%OPTION%"=="6" goto UPDATE
if "%OPTION%"=="7" goto OPEN
if "%OPTION%"=="8" goto STATUS
if "%OPTION%"=="9" goto EXIT

echo.
echo [!] INVALID OPTION!
pause
goto MENU

:SINGLE
cls
echo.
echo  =============== SINGLE VIDEO =================
echo.
set "URL="
set /p "URL=Paste Video URL: "
if not defined URL goto MENU

call :SELECT_QUALITY
if errorlevel 1 goto MENU

echo.
echo [SYSTEM] DOWNLOAD INITIALIZED
echo [SYSTEM] RETRY SUPPORT ENABLED
echo.

yt-dlp %JS% %RETRY% --continue --progress --newline --no-playlist --download-archive "%ARCHIVE%" -f "%FORMAT%" --merge-output-format mp4 --windows-filenames -P "%DOWNLOAD_DIR%" -o "%%(title)s.%%(ext)s" "%URL%"

call :RESULT
goto MENU

:PLAYLIST
cls
echo.
echo  =============== PLAYLIST DOWNLOAD ===============
echo.
set "URL="
set /p "URL=Paste Playlist URL: "
if not defined URL goto MENU

call :SELECT_QUALITY
if errorlevel 1 goto MENU

echo.
echo [SYSTEM] PLAYLIST DOWNLOAD INITIALIZED
echo.

yt-dlp %JS% %RETRY% --continue --progress --newline --yes-playlist --ignore-errors --download-archive "%ARCHIVE%" -f "%FORMAT%" --merge-output-format mp4 --windows-filenames -P "%DOWNLOAD_DIR%" -o "%%(playlist_title)s\%%(playlist_index)03d - %%(title)s.%%(ext)s" "%URL%"

call :RESULT
goto MENU

:SELECT_QUALITY
cls
set "FORMAT="
echo.
echo  =============== QUALITY SELECTOR ===============
echo.
echo       [1] BEST AVAILABLE
echo       [2] 360p
echo       [3] 480p
echo       [4] 720p HD
echo       [5] 1080p FULL HD
echo       [6] 1440p 2K
echo       [7] 2160p 4K
echo       [8] APPROXIMATE FILE SIZE LIMIT
echo       [9] BACK TO MENU
echo.
set "Q="
set /p "Q=SELECT QUALITY: "

if "%Q%"=="1" set "FORMAT=bv*+ba/b"
if "%Q%"=="2" set "FORMAT=bv*[height<=360]+ba/b[height<=360]"
if "%Q%"=="3" set "FORMAT=bv*[height<=480]+ba/b[height<=480]"
if "%Q%"=="4" set "FORMAT=bv*[height<=720]+ba/b[height<=720]"
if "%Q%"=="5" set "FORMAT=bv*[height<=1080]+ba/b[height<=1080]"
if "%Q%"=="6" set "FORMAT=bv*[height<=1440]+ba/b[height<=1440]"
if "%Q%"=="7" set "FORMAT=bv*[height<=2160]+ba/b[height<=2160]"

if "%Q%"=="8" goto SIZE
if "%Q%"=="9" exit /b 1

if defined FORMAT exit /b 0

echo Invalid selection!
pause
goto SELECT_QUALITY

:SIZE
cls
echo.
echo  =============== FILE SIZE LIMIT ===============
echo.
echo       [1] 100 MB
echo       [2] 250 MB
echo       [3] 500 MB
echo       [4] 1000 MB
echo       [5] 2000 MB
echo       [6] CUSTOM MB
echo       [7] BACK
echo.
set "S="
set "SIZE="
set /p "S=SELECT SIZE: "

if "%S%"=="1" set "SIZE=100"
if "%S%"=="2" set "SIZE=250"
if "%S%"=="3" set "SIZE=500"
if "%S%"=="4" set "SIZE=1000"
if "%S%"=="5" set "SIZE=2000"
if "%S%"=="6" goto CUSTOM_SIZE
if "%S%"=="7" goto SELECT_QUALITY

if not defined SIZE goto SIZE

goto APPLY_SIZE

:CUSTOM_SIZE
set "SIZE="
set /p "SIZE=Enter size in MB (digits only): "

if not defined SIZE goto SIZE

echo(%SIZE%| findstr /r "^[0-9][0-9]*$" >nul
if errorlevel 1 (
    echo Invalid number!
    pause
    goto CUSTOM_SIZE
)

:APPLY_SIZE
set "FORMAT=b[filesize<%SIZE%M]/b[filesize_approx<%SIZE%M]"
exit /b 0

:AUDIO
cls
echo.
echo  =============== MP3 AUDIO DOWNLOAD ===============
echo.
where ffmpeg >nul 2>&1
if errorlevel 1 (
    echo [ERROR] FFmpeg is required for MP3 extraction.
    pause
    goto MENU
)

set "URL="
set /p "URL=Paste Video URL: "
if not defined URL goto MENU

echo.
echo [SYSTEM] AUDIO EXTRACTION STARTED
echo.

yt-dlp %JS% %RETRY% --continue --progress --newline --no-playlist --download-archive "%ARCHIVE%" -x --audio-format mp3 --audio-quality 0 --windows-filenames -P "%DOWNLOAD_DIR%" -o "%%(title)s.%%(ext)s" "%URL%"

call :RESULT
goto MENU

:FORMATS
cls
echo.
echo  =============== FORMAT EXPLORER ===============
echo.
set "URL="
set /p "URL=Paste Video URL: "
if not defined URL goto MENU

yt-dlp %JS% -F "%URL%"
echo.
pause
goto MENU

:HISTORY
cls
echo.
echo  =============== DOWNLOAD HISTORY ===============
echo.
if exist "%ARCHIVE%" (
    type "%ARCHIVE%"
) else (
    echo No completed downloads recorded.
)
echo.
pause
goto MENU

:UPDATE
cls
echo.
echo  =============== YT-DLP UPDATE ===============
echo.
py -m pip install -U "yt-dlp[default]"
if errorlevel 1 (
    echo.
    echo Update failed. Check Python and pip installation.
) else (
    echo.
    echo Update command completed.
)
pause
goto MENU

:OPEN
if not exist "%DOWNLOAD_DIR%" mkdir "%DOWNLOAD_DIR%"
start "" "%DOWNLOAD_DIR%"
goto MENU

:STATUS
cls
echo.
echo  =============== SYSTEM DIAGNOSTICS ===============
echo.
echo YT-DLP:
yt-dlp --version
echo.
echo DENO:
where deno
if errorlevel 1 echo Deno not found.
echo.
echo FFMPEG:
where ffmpeg
if errorlevel 1 echo FFmpeg not found.
echo.
echo PYTHON:
py --version
echo.
echo DOWNLOAD DIRECTORY:
echo %DOWNLOAD_DIR%
echo.
echo DISK SPACE:

for %%D in ("%DOWNLOAD_DIR%") do set "DRIVE_LETTER=%%~dD"
set "DRIVE_LETTER=%DRIVE_LETTER:~0,1%"

powershell -NoProfile -Command "$d=Get-PSDrive -Name '%DRIVE_LETTER%' -ErrorAction Stop; Write-Host ('Free Space : {0:N2} GB' -f ($d.Free/1GB)); Write-Host ('Used Space : {0:N2} GB' -f ($d.Used/1GB))"

if errorlevel 1 echo Unable to retrieve disk information.

echo.
pause
goto MENU

:RESULT
echo.
if errorlevel 1 (
    echo [ERROR] DOWNLOAD FAILED.
    echo Check the error message above.
) else (
    echo [SUCCESS] DOWNLOAD PROCESS COMPLETED.
)
echo.
echo Download location: %DOWNLOAD_DIR%
pause
exit /b

:EXIT
cls
echo.
echo  ==================================================
echo.
echo              MOHIT TERMINAL
echo.
echo                 SESSION CLOSED
echo.
echo             THANK YOU FOR USING
echo.
echo  ==================================================
echo.
timeout /t 2 >nul
exit /b
