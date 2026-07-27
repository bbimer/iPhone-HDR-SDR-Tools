@echo off
rem ============================================================
rem  iPhone HDR->SDR tonemap (ProRes 422 LT master for AE)
rem  Drag & drop one or more iPhone HDR clips onto this file.
rem  Output: {name}_SDR709.mov next to the source.
rem  Needs ffmpeg (full build, gyan.dev) in PATH or next to .bat
rem ============================================================
setlocal enabledelayedexpansion

if "%~1"=="" (
  echo Drag video files onto this .bat
  pause & exit /b
)

set "FF=ffmpeg"
where ffmpeg >nul 2>nul
if errorlevel 1 (
  if exist "%~dp0ffmpeg.exe" ( set "FF=%~dp0ffmpeg.exe" ) else (
    echo ffmpeg not found. Install the FULL build from gyan.dev and add to PATH,
    echo or put ffmpeg.exe next to this .bat
    pause & exit /b
  )
)

:loop
if "%~1"=="" goto done
echo.
echo ==== %~nx1 ====

rem --- best path: libplacebo (BT.2390 tonemap + perceptual gamut) ---
"%FF%" -y -hide_banner -loglevel warning -i "%~1" ^
  -vf "libplacebo=tonemapping=bt.2390:gamut_mode=perceptual:colorspace=bt709:color_primaries=bt709:color_trc=bt709:format=yuv422p10le,setsar=1" ^
  -c:v prores_ks -profile:v 1 -vendor apl0 ^
  -color_primaries bt709 -color_trc bt709 -colorspace bt709 ^
  -c:a pcm_s16le ^
  "%~dpn1_SDR709.mov"

if errorlevel 1 (
  echo libplacebo failed/missing - fallback: zscale + hable
  "%FF%" -y -hide_banner -loglevel warning -i "%~1" ^
    -vf "zscale=t=linear:npl=100,format=gbrpf32le,zscale=p=bt709,tonemap=hable:desat=0,zscale=t=bt709:m=bt709:r=tv,format=yuv422p10le,setsar=1" ^
    -c:v prores_ks -profile:v 1 -vendor apl0 ^
    -color_primaries bt709 -color_trc bt709 -colorspace bt709 ^
    -c:a pcm_s16le ^
    "%~dpn1_SDR709.mov"
)

shift
goto loop

:done
echo.
echo All done.
pause
