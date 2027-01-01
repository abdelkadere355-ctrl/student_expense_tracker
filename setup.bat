@echo off
cd /d "%~dp0"
call flutter create --platforms=android .
call flutter pub get
call flutter run
pause
