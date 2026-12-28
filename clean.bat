@echo off
setlocal

if exist smytm.exe del /f /q smytm.exe
if exist smytm del /f /q smytm

if exist build rd /s /q build
if exist dist rd /s /q dist
if exist man rd /s /q man

if exist packaging\arch\src rd /s /q packaging\arch\src
if exist packaging\arch\pkg rd /s /q packaging\arch\pkg

for %%F in (packaging\arch\*.pkg.tar* packaging\arch\*.sig) do (
    if exist "%%F" del /f /q "%%F"
)

echo Clean complete.
