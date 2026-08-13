@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
pushd "%~dp0"

echo ==================================================
echo  ПРОВЕРКА КОМПЛЕКТА КАТАЛОГА
echo  Папка: %cd%
echo ==================================================
echo.

set FAIL=0

call :one "Dekraft_Master_v5.5_FINAL.csv" "c4b8b550ac01ea35e1242288d78e9b5b77442af70afbaea72565dd76a0dcca40"
call :one "Dekraft_Index_v5.5_FINAL.csv" "79a107e536214b838ddff81964d70f73541c2ae3e17d9b0b1fdcaad801065ba0"
call :exist "ЭКСПЛИКАЦИЯ_полная.csv"
call :exist "каталог декрафт ексель полный.csv"

echo.
echo Строки Master и Index должны быть 3477:
find /c /v "" "Dekraft_Master_v5.5_FINAL.csv"
find /c /v "" "Dekraft_Index_v5.5_FINAL.csv"
echo.

if !FAIL!==1 (
    echo [ИТОГ] ЕСТЬ ПРОБЛЕМЫ - см. выше
) else (
    echo [ИТОГ] КОМПЛЕКТ ПОЛНЫЙ И ЦЕЛОСТНЫЙ
)
echo.
pause
popd
exit /b

:exist
if exist "%~1" (
    echo [OK] %~1
) else (
    echo [ОТСУТСТВУЕТ] %~1
    set FAIL=1
)
exit /b

:one
if not exist "%~1" (
    echo [ОТСУТСТВУЕТ] %~1
    set FAIL=1
    exit /b
)
certutil -hashfile "%~1" SHA256 | findstr /i /c:"%~2" >nul
if errorlevel 1 (
    echo [SHA НЕ СОВПАДАЕТ] %~1
    set FAIL=1
) else (
    echo [OK] %~1
)
exit /b