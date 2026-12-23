@echo off
cd /d "%~dp0"
where flutter >nul 2>nul || (echo Flutter is not installed or not in PATH. & pause & exit /b 1)
call flutter create . --platforms=android,ios || goto :fail
if exist test\widget_test.dart del test\widget_test.dart
powershell -NoProfile -Command "$p='android\app\src\main\AndroidManifest.xml'; $t=Get-Content -Raw $p; if($t -notmatch 'android.permission.INTERNET'){$t=$t.Replace('<application','<uses-permission android:name=\"android.permission.INTERNET\"/><application'); Set-Content -Encoding ascii $p $t}" || goto :fail
call flutter pub get || goto :fail
call flutter run || goto :fail
pause
exit /b 0
:fail
echo Something failed. Copy the error above.
pause
