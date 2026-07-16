@echo off
setlocal

set "LOCAL_ARG=%~1"
set "BASE_ARG=%~2"
set "REMOTE_ARG=%~3"
set "MERGED_ARG=%~4"

if "%LOCAL_ARG%"=="" set "LOCAL_ARG=%LOCAL%"
if "%BASE_ARG%"=="" set "BASE_ARG=%BASE%"
if "%REMOTE_ARG%"=="" set "REMOTE_ARG=%REMOTE%"
if "%MERGED_ARG%"=="" set "MERGED_ARG=%MERGED%"

if "%LOCAL_ARG%"=="" (
    echo [nvim-mergetool] Missing LOCAL file argument.
    exit /b 1
)
if "%BASE_ARG%"=="" (
    echo [nvim-mergetool] Missing BASE file argument.
    exit /b 1
)
if "%REMOTE_ARG%"=="" (
    echo [nvim-mergetool] Missing REMOTE file argument.
    exit /b 1
)
if "%MERGED_ARG%"=="" (
    echo [nvim-mergetool] Missing MERGED file argument.
    exit /b 1
)

nvim -d -O -f "%LOCAL_ARG%" "%BASE_ARG%" "%REMOTE_ARG%" "%MERGED_ARG%" -c "4wincmd w | wincmd J | wincmd t"
exit /b %ERRORLEVEL%
