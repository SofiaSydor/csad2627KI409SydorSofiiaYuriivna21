@echo off
if not exist package-lock.json goto install_deps
call npm ci
if %errorlevel% neq 0 exit /b %errorlevel%
goto deps_done

:install_deps
call npm install
if %errorlevel% neq 0 exit /b %errorlevel%

:deps_done
call npm test
if %errorlevel% neq 0 exit /b %errorlevel%
call npm run build
if %errorlevel% neq 0 exit /b %errorlevel%
