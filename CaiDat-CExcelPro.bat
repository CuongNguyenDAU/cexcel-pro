@echo off
setlocal
cd /d "%~dp0"
echo ========================================================
echo   CExcel Pro v3.0 - Cai dat cho Excel Desktop (Offline/Other PC)
echo ========================================================
echo.

set "DEST_DIR=C:\CExcelPro"
if not exist "%DEST_DIR%" mkdir "%DEST_DIR%"

if exist "manifest.prod.xml" (
    copy /Y "manifest.prod.xml" "%DEST_DIR%\manifest.xml" >nul
) else if exist "manifest.xml" (
    copy /Y "manifest.xml" "%DEST_DIR%\manifest.xml" >nul
) else (
    echo [1/3] Dang tai manifest.xml tu GitHub Pages...
    curl.exe -fsSL "https://cuongnguyendau.github.io/cexcel-pro/manifest.xml" -o "%DEST_DIR%\manifest.xml"
)

if not exist "%DEST_DIR%\manifest.xml" (
    echo [LOI] Khong tim thay hoac khong tai duoc manifest.xml!
    pause
    exit /b 1
)
echo [1/3] Da luu manifest vao %DEST_DIR%\manifest.xml

echo [2/3] Dang chia se thu muc %DEST_DIR% ...
net share CExcelPro="%DEST_DIR%" /GRANT:Everyone,READ >nul 2>&1
if errorlevel 1 (
    echo [LUU Y] Chua co quyen Admin de tu Share thu muc %DEST_DIR%.
    echo         Neu Excel khong thay tab Shared Folder, hay chay file nay bang "Run as administrator"
    echo         hoac chuot phai %DEST_DIR% -> Properties -> Sharing -> Share...
) else (
    echo       Da share: \\%COMPUTERNAME%\CExcelPro
)

echo [3/3] Dang dang ky tu dong nap Add-in & Trusted Catalog vao Registry...
set "CAT_URL=\\%COMPUTERNAME%\CExcelPro"
set "REG_KEY=HKCU\Software\Microsoft\Office\16.0\WEF\TrustedCatalogs\{8a7c4e91-5d12-4b6b-9f30-362f4f5b23ff}"
reg add "HKCU\Software\Microsoft\Office\16.0\WEF\Developer" /v "8a7c4e91-5d12-4b6b-9f30-362f4f5b23ff" /t REG_SZ /d "%DEST_DIR%\manifest.xml" /f >nul
reg add "%REG_KEY%" /v "Id" /t REG_SZ /d "{8a7c4e91-5d12-4b6b-9f30-362f4f5b23ff}" /f >nul
reg add "%REG_KEY%" /v "Url" /t REG_SZ /d "%CAT_URL%" /f >nul
reg add "%REG_KEY%" /v "Flags" /t REG_DWORD /d 1 /f >nul

echo.
echo ========================================================
echo   HOAN TAT! CAC BUOC TIEP THEO TRONG EXCEL:
echo ========================================================
echo   1. Mo Microsoft Excel (neu dang mo hay dong va mo lai)
echo   2. Tab "CExcel Pro" se TU DONG xuat hien vinh vien tren Ribbon!
echo   3. (Du phong) Hoac vao Home -^> Add-ins -^> More Add-ins -^> SHARED FOLDER.
echo.
pause
