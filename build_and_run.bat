@echo off
cd /d "C:\ConfigParser"
echo Cleaning...
del lex.yy.c config.tab.c config.tab.h config_parser.exe 2>nul
echo Flex...
flex config.l
if %errorlevel% neq 0 goto error
echo Bison...
bison -d config.y
if %errorlevel% neq 0 goto error
echo GCC...
gcc main.c config.tab.c lex.yy.c -o config_parser.exe
if %errorlevel% neq 0 goto error
echo Running...
config_parser.exe input.conf
echo Done!
pause
exit /b 0
:error
echo Error! Check above.
pause

