@echo off
rem ============================================================
rem  iPhone HDR->SDR tonemap (HEVC 10-bit, small files)
rem  Same as tonemap_prores.bat but ~10x smaller output.
rem  ProRes scrubs faster in AE; use this one to save disk space.
rem  Output: {name}_SDR709.mp4
rem ============================================================
setlocal enabledelayedexpansion

if "%~1"=="" ( echo Drag video files onto this .bat & pause & exit /b )

set "FF=ffmpeg"
where ffmpeg >nul 2>nul
if errorlevel 1 (
  if exist "%~dp0ffmpeg.exe" ( set "FF=%~dp0ffmpeg.exe" ) else (
    echo ffmpeg not found ^(gyan.dev full build^). & pause & exit /b
  )
)

:loop
if "%~1"=="" goto done
echo.
echo ==== %~nx1 ====

"%FF%" -y -hide_banner -loglevel warning -i "%~1" ^
  -vf "libplacebo=tonemapping=bt.2390:gamut_mode=perceptual:colorspace=bt709:color_primaries=bt709:color_trc=bt709:format=yuv420p10le,setsar=1" ^
  -c:v libx265 -preset medium -crf 16 -tag:v hvc1 ^
  -color_primaries bt709 -color_trc bt709 -colorspace bt709 ^
  -c:a aac -b:a 256k ^
  "%~dpn1_SDR709.mp4"

if errorlevel 1 (
  echo libplacebo failed/missing - fallback: zscale + hable
  "%FF%" -y -hide_banner -loglevel warning -i "%~1" ^
    -vf "zscale=t=linear:npl=100,format=gbrpf32le,zscale=p=bt709,tonemap=hable:desat=0,zscale=t=bt709:m=bt709:r=tv,format=yuv420p10le,setsar=1" ^
    -c:v libx265 -preset medium -crf 16 -tag:v hvc1 ^
    -color_primaries bt709 -color_trc bt709 -colorspace bt709 ^
    -c:a aac -b:a 256k ^
    "%~dpn1_SDR709.mp4"
)

shift
goto loop

:done
echo.
echo All done.
pause
