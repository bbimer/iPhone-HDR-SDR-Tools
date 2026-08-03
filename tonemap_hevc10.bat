@echo off
rem ============================================================
rem  iPhone HDR->SDR tonemap (HEVC 10-bit MP4 compact master)
rem  Batch Queue Mode with ASCII Art Banner & Real-Time Progress
rem  Output: {name}_SDR709_v1.mp4
rem ============================================================
setlocal enabledelayedexpansion
color 0A
chcp 65001 >nul

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0banner.ps1"


if "%~1"=="" (
  echo  [!] Drag ^& drop one or multiple video files onto this .bat
  echo.
  pause & exit /b
)

set "FF=ffmpeg"
where ffmpeg >nul 2>nul
if errorlevel 1 (
  if exist "%~dp0ffmpeg.exe" ( set "FF=%~dp0ffmpeg.exe" ) else (
    echo  [!] ffmpeg not found. Install ffmpeg and add to PATH,
    echo  or put ffmpeg.exe next to this .bat
    echo.
    pause & exit /b
  )
)

rem Count total files passed
set TOTAL=0
for %%A in (%*) do set /a TOTAL+=1
set COUNT=0

echo =========================================================================================================================
echo  iPhone HDR to SDR Tonemapper (HEVC 10-bit MP4)
echo  Queue Total: %TOTAL% file(s)
echo =========================================================================================================================

:loop
if "%~1"=="" goto done
set /a COUNT+=1
echo.
echo [%COUNT%/%TOTAL%] Processing: %~nx1

"%FF%" -y -hide_banner -loglevel error -stats -i "%~1" ^
  -vf "libplacebo=tonemapping=mobius:gamut_mode=perceptual:colorspace=bt709:color_primaries=bt709:color_trc=bt709:format=yuv420p10le,setsar=1" ^
  -c:v libx265 -preset medium -crf 16 -tag:v hvc1 ^
  -color_primaries bt709 -color_trc bt709 -colorspace bt709 ^
  -c:a aac -b:a 256k ^
  "%~dpn1_SDR709_v1.mp4"

if errorlevel 1 (
  echo.
  echo  [Notice] Fallback: zscale + mobius for %~nx1
  "%FF%" -y -hide_banner -loglevel error -stats -i "%~1" ^
    -vf "zscale=t=linear:npl=220,format=gbrpf32le,zscale=p=bt709,tonemap=mobius:param=0.4:desat=0.5,zscale=t=bt709:m=bt709:r=tv,format=yuv420p10le,setsar=1" ^
    -c:v libx265 -preset medium -crf 16 -tag:v hvc1 ^
    -color_primaries bt709 -color_trc bt709 -colorspace bt709 ^
    -c:a aac -b:a 256k ^
    "%~dpn1_SDR709_v1.mp4"
)

echo [%COUNT%/%TOTAL%] Done ^> %~n1_SDR709_v1.mp4
shift
goto loop

:done
echo.
echo =========================================================================================================================
echo  All %TOTAL% file(s) successfully processed!
echo =========================================================================================================================
pause
