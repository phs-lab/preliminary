@echo off
rem =====================================================================
rem  DrawDiagram.bat - wrapper for DrawDiagram.vbs (cscript //nologo)
rem
rem  ASCII ONLY, CRLF LINE ENDINGS. Do not put non-ASCII text in this file.
rem  The console code page here is 65001 (UTF-8). A batch file saved in
rem  CP949 gets mis-decoded, cmd.exe loses the line offsets and starts
rem  executing fragments of comment lines. LF-only line endings break it
rem  the same way. ASCII + CRLF is code-page independent and safe.
rem
rem   - Switches to this file's own folder first, so it can be called from
rem     anywhere and still act on DrawDiagram.vbs in the same folder.
rem   - Passes every command line argument through unchanged (%*).
rem   - Returns the exit code of DrawDiagram.vbs (0 = success).
rem   - Switches the console to code page 949 for the run, then restores it.
rem     cscript writes WScript.Echo output in the ANSI code page (949 on a
rem     Korean Windows), so on a UTF-8 (65001) console every Korean string
rem     comes out as mojibake. Switching for the duration of the run fixes
rem     the display without touching the .vbs.
rem
rem  Usage
rem    DrawDiagram.bat                                   defaults
rem    DrawDiagram.bat -f .\Sample02.xlsx
rem    DrawDiagram.bat -f .\Sample02.xlsx -e DeleteInsert
rem    DrawDiagram.bat -f .\Sample02.xlsx -d Portrait
rem    DrawDiagram.bat -m test
rem    DrawDiagram.bat -h
rem =====================================================================

setlocal
pushd "%~dp0"

if not exist "DrawDiagram.vbs" (
    echo [ERROR] DrawDiagram.vbs not found in %~dp0
    popd
    endlocal
    exit /b 1
)

rem Remember the current console code page so it can be put back afterwards.
rem Token 2 after the colon is the number on every localized chcp message.
set "OLDCP="
for /f "tokens=2 delims=:" %%A in ('chcp') do set "OLDCP=%%A"
set "OLDCP=%OLDCP: =%"
chcp 949 >nul

cscript //nologo "DrawDiagram.vbs" %*
set "RC=%ERRORLEVEL%"

if defined OLDCP chcp %OLDCP% >nul
popd
endlocal & exit /b %RC%
