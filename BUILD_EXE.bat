@echo off
chcp 65001 >nul
setlocal
title Music Finder — сборка EXE
echo.
echo Music Finder для Windows 11
echo ---------------------------
where dotnet >nul 2>nul
if errorlevel 1 (
  echo Не найден .NET 8 SDK.
  echo Установите .NET 8 SDK с сайта:
  echo https://dotnet.microsoft.com/download/dotnet/8.0
  echo Затем снова запустите BUILD_EXE.bat
  pause
  exit /b 1
)
echo Сборка автономного EXE для Windows x64...
dotnet publish "%~dp0MusicFinder.csproj" -c Release -r win-x64 --self-contained true -p:PublishSingleFile=true -p:IncludeNativeLibrariesForSelfExtract=true -p:EnableCompressionInSingleFile=true -o "%~dp0Готовая_программа"
if errorlevel 1 (
  echo.
  echo Сборка не удалась. Проверьте, установлен ли .NET 8 SDK.
  pause
  exit /b 1
)
echo.
echo ГОТОВО!
echo Запускайте файл:
echo %~dp0Готовая_программа\MusicFinder.exe
pause
