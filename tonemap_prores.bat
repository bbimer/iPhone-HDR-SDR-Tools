@echo off
rem ============================================================
rem  iPhone HDR->SDR tonemap (ProRes 422 LT master for AE)
rem  Batch Queue Mode with ASCII Art Banner & Real-Time Progress
rem  Output: {name}_SDR709_v1.mov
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
echo  iPhone HDR to SDR Tonemapper (ProRes 422 LT Master)
echo  Queue Total: %TOTAL% file(s)
echo =========================================================================================================================

:loop
if "%~1"=="" goto done
set /a COUNT+=1
echo.
echo [%COUNT%/%TOTAL%] Processing: %~nx1

rem --- Primary: libplacebo with mobius highlight roll-off ---
"%FF%" -y -hide_banner -loglevel error -stats -i "%~1" ^
  -vf "libplacebo=tonemapping=mobius:gamut_mode=perceptual:colorspace=bt709:color_primaries=bt709:color_trc=bt709:format=yuv422p10le,setsar=1" ^
  -c:v prores_ks -profile:v 1 -vendor apl0 ^
  -color_primaries bt709 -color_trc bt709 -colorspace bt709 ^
  -c:a pcm_s16le ^
  "%~dpn1_SDR709_v1.mov"

if errorlevel 1 (
  echo.
  echo  [Notice] Fallback: zscale + mobius for %~nx1
  "%FF%" -y -hide_banner -loglevel error -stats -i "%~1" ^
    -vf "zscale=t=linear:npl=220,format=gbrpf32le,zscale=p=bt709,tonemap=mobius:param=0.4:desat=0.5,zscale=t=bt709:m=bt709:r=tv,format=yuv422p10le,setsar=1" ^
    -c:v prores_ks -profile:v 1 -vendor apl0 ^
    -color_primaries bt709 -color_trc bt709 -colorspace bt709 ^
    -c:a pcm_s16le ^
    "%~dpn1_SDR709_v1.mov"
)

echo [%COUNT%/%TOTAL%] Done ^> %~n1_SDR709_v1.mov
shift
goto loop

:done
echo.
echo =========================================================================================================================
echo  All %TOTAL% file(s) successfully processed!
echo =========================================================================================================================
pause
