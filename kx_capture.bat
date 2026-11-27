@echo off
rem Kansorix compatibility capture. Run on a real Windows PC (cmd.exe).
rem Works only inside %TEMP%\kx_test and deletes nothing else.
rem Test commands are the lines starting with ## at the end of this file.
setlocal enabledelayedexpansion
set "SELF=%~f0"
set "OUT=%~dp0kx_capture.txt"
set "W=%TEMP%\kx_test"
if exist "%W%" rd /s /q "%W%"
md "%W%"
cd /d "%W%"
call :run > "%OUT%" 2>&1
cd /d "%~dp0"
rd /s /q "%W%"
echo Saved: %OUT%
if not defined CI pause
exit /b 0

:run
for /f "usebackq delims=" %%L in (`findstr /b "##" "%SELF%"`) do (
  set "CASE=%%L"
  set "CASE=!CASE:~2!"
  echo.
  echo [CMD] !CASE!
  cmd /d /c "!CASE!"
  echo [rc=!errorlevel!]
)
exit /b 0

##ver
##echo hello
##echo.
##echo   spaced   text
##md a\b\c
##md a\b\c
##dir a /b
##echo x> f.txt
##type f.txt
##copy f.txt g.txt
##copy f.txt f.txt
##ren g.txt h.txt
##move h.txt a
##dir a /b
##del a\h.txt
##del a\h.txt
##rd a
##rd /s /q a
##rd nodir
##type nofile.txt
##nosuchcmd
##dir nofile.x
##cd nodir
##if exist f.txt echo yes
##if not exist f.txt echo no
##if a==a echo eq
##if /i A==a echo ieq
##for %i in (1 2 3) do @echo n=%i
##for /l %i in (1,2,7) do @echo l=%i
##dir nofile && echo ok
##dir nofile || echo failed
##echo a & echo b
##set /a 2+3*4
##set /a 7/2
##set /a 10%3
##set NOPE
##echo x> a.txt & echo y>> a.txt & type a.txt
##echo b> s.txt & echo c>> s.txt & echo a>> s.txt & sort s.txt
##sort /r s.txt
##type s.txt | find /c /v ""
##type s.txt | find "a"
##find /c /v "" s.txt
##findstr /n "a c" s.txt
##findstr /c:"b" s.txt
##echo hello | findstr /i HELLO
##attrib +r s.txt
##attrib s.txt
##del s.txt
##attrib -r s.txt
##md t1\t2 & echo x> t1\f.txt & tree
##tree /f /a t1
##xcopy t1 t3 /s /e /i
##dir /b t3
##where cmd
##hostname
##chcp
##echo y| choice /c yn
##find
##findstr
##bootrec
##ntbackup
##bootcfg
##net send a b
