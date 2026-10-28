@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
echo Pornirea scripturilor Python...
set PYTHON_PATH=c:\Users\necul\AppData\Local\Programs\Python\Python312\python.exe
:: Diacriticele din output-ul scripturilor nu mai dau eroare cand output-ul merge in fisier
set PYTHONIOENCODING=utf-8
set LOG_FILE=C:\Folder1\fisiere_gata\errors.log
:: Data/ora independenta de setarile regionale Windows (ex. 20261026_181218)
for /f %%a in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set TIMESTAMP=%%a
set NEW_LOG_FILE=C:\Folder1\fisiere_gata\errors_%TIMESTAMP%.log
set OUT_TMP=%TEMP%\bebe_output_%TIMESTAMP%.txt
echo Logfile: %NEW_LOG_FILE% > "%NEW_LOG_FILE%"
echo Pornit: %DATE% %TIME% >> "%NEW_LOG_FILE%"
set SCRIPTS[0]=e:\Carte\BB\17 - Site Leadership\alte\Ionel Balauta\Aryeht\Task 1 - Traduce tot site-ul\Doar Google Web\Andreea\Meditatii\Sedinta 18\ENGLEZA\Parsing WEBSITE - EN.py
set SCRIPTS[1]=e:\Carte\BB\17 - Site Leadership\alte\Ionel Balauta\Aryeht\Task 1 - Traduce tot site-ul\Doar Google Web\Andreea\Meditatii\Sedinta 4 internet\replace_nbsp_cu_un_singur_spatiu_in_tagurile.py
set SCRIPTS[2]=e:\Carte\BB\17 - Site Leadership\alte\Ionel Balauta\Aryeht\Task 1 - Traduce tot site-ul\Doar Google Web\Andreea\Meditatii\Sedinta 4 internet\Sterge spatiile goale duble din tagurile (varianta FINALA).py
set SCRIPTS[3]=e:\Carte\BB\17 - Site Leadership\alte\Ionel Balauta\Aryeht\Task 1 - Traduce tot site-ul\Doar Google Web\Andreea\Meditatii\Sedinta 9 (2022) (EMAIL)\BEBE-PARSING-Python (FARA SUBFOLDER).py
set SCRIPTS[4]=e:\Carte\BB\17 - Site Leadership\alte\Ionel Balauta\Aryeht\Task 1 - Traduce tot site-ul\Doar Google Web\Andreea\Meditatii\2023\Schimba tagurile p class text obisnuit2 in H2 si H3.py
set SCRIPTS[5]=e:\Carte\BB\17 - Site Leadership\alte\Ionel Balauta\Aryeht\Task 1 - Traduce tot site-ul\Doar Google Web\Andreea\Meditatii\2023\inlocuieste-fisiere-gata-design-categorii.py
set SCRIPTS[6]=e:\Carte\BB\17 - Site Leadership\alte\Ionel Balauta\Aryeht\Task 1 - Traduce tot site-ul\Doar Google Web\Andreea\Meditatii\2023\Inlocuieste fiecare icon-facebook jpg cu imaginea nou creata EN.py
set SCRIPTS[7]=e:\Carte\BB\17 - Site Leadership\alte\Ionel Balauta\Aryeht\Task 1 - Traduce tot site-ul\Doar Google Web\Andreea\Meditatii\Sedinta 18\ENGLEZA\Ultimul_find_and_replace_1-EN.py
set SCRIPTS[8]=e:\Carte\BB\17 - Site Leadership\alte\Ionel Balauta\Aryeht\Task 1 - Traduce tot site-ul\Doar Google Web\Andreea\Meditatii\Sedinta 18\ENGLEZA\Categorii final 2025\Adauga imagine minimalizata in categorii EN - FIX.py
set SCRIPTS[9]=e:\Carte\BB\17 - Site Leadership\alte\Ionel Balauta\Aryeht\Task 1 - Traduce tot site-ul\Doar Google Web\Andreea\Meditatii\Sedinta 18\ENGLEZA\Replace-Flags SUS - EN.py
set SCRIPTS[10]=e:\Carte\BB\17 - Site Leadership\alte\Ionel Balauta\Aryeht\Task 1 - Traduce tot site-ul\Doar Google Web\Andreea\Meditatii\Sedinta 18\sync_article_dates_fisier_curent.py
set SCRIPTS[11]=e:\Carte\BB\17 - Site Leadership\alte\Ionel Balauta\Aryeht\Task 1 - Traduce tot site-ul\Doar Google Web\Andreea\Meditatii\Sedinta 18\fix_schema_org_fisier_curent.py
set /a count=0
set /a total=12
set /a errors=0
for /L %%i in (0,1,11) do (
    set /a nr=%%i+1
    echo.
    echo ============================================================
    echo Rulare script !nr! din %total%: !SCRIPTS[%%i]!
    echo ============================================================

    >> "%NEW_LOG_FILE%" echo.
    >> "%NEW_LOG_FILE%" echo ============================================================
    >> "%NEW_LOG_FILE%" echo SCRIPT !nr! din %total%: !SCRIPTS[%%i]!
    >> "%NEW_LOG_FILE%" echo ============================================================

    REM output-ul apare imediat in CMD si se salveaza si in log
    "%PYTHON_PATH%" "e:\Carte\BB\17 - Site Leadership\alte\Ionel Balauta\Aryeht\Task 1 - Traduce tot site-ul\Doar Google Web\Andreea\Meditatii\Sedinta 18\ruleaza_live.py" "!SCRIPTS[%%i]!" "%OUT_TMP%"
    set RC=!ERRORLEVEL!

    type "%OUT_TMP%" >> "%NEW_LOG_FILE%"

    if !RC! NEQ 0 (
        >> "%NEW_LOG_FILE%" echo EROARE - Scriptul !SCRIPTS[%%i]! a esuat cu codul !RC!
        echo EROARE - Scriptul a esuat cu codul !RC!
        set /a errors+=1
    ) else (
        >> "%NEW_LOG_FILE%" echo [OK] Script finalizat cu succes
        echo [OK] Script finalizat cu succes
    )

    set /a count+=1

    REM Timeout mai lung dupa scriptul 7 (normalizare lead-uri)
    if %%i==7 (
        echo [ASTEPTARE] Pauza de 5 secunde dupa normalizare lead-uri...
        timeout /t 5 >nul
    ) else (
        timeout /t 2 >nul
    )
)
if exist "%OUT_TMP%" del "%OUT_TMP%"
set /a ok=count-errors
call :rezumat
echo.
echo ============================================================
echo RAPORT FINAL
echo ============================================================
echo Total scripturi: %total%
echo Scripturi rulate cu succes: %ok%
echo Scripturi cu erori: %errors%
if %errors% GTR 0 (
    echo.
    echo SCRIPTURI CU ERORI:
    "%PYTHON_PATH%" "e:\Carte\BB\17 - Site Leadership\alte\Ionel Balauta\Aryeht\Task 1 - Traduce tot site-ul\Doar Google Web\Andreea\Meditatii\Sedinta 18\erori_cmd.py" "%NEW_LOG_FILE%"
)
echo.
if %errors% GTR 0 (
    echo [ATENTIE] Au aparut erori. Verificati %NEW_LOG_FILE%
) else (
    echo [SUCCES] Toate scripturile au rulat cu succes!
)
echo.
echo Log file: %NEW_LOG_FILE%
echo (la final are sectiunea REZUMAT PROBLEME: fiecare problema pe un rand, EROARE - descriere)
echo.
pause
goto :eof

:rezumat
:: Aduna toate problemele din log si le scrie la final, fiecare ca: EROARE - <descriere>
>> "%NEW_LOG_FILE%" echo.
>> "%NEW_LOG_FILE%" echo Total scripturi: %total% / cu erori: %errors%
>> "%NEW_LOG_FILE%" echo Terminat: %DATE% %TIME%
"%PYTHON_PATH%" "e:\Carte\BB\17 - Site Leadership\alte\Ionel Balauta\Aryeht\Task 1 - Traduce tot site-ul\Doar Google Web\Andreea\Meditatii\Sedinta 18\rezumat_log.py" "%NEW_LOG_FILE%"
goto :eof
