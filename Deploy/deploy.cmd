@echo off
echo ============================================
echo  DEPLOY SISTEM SEWA KOSTUM
echo ============================================

REM Set Java Home
set "JAVA_HOME=C:\Program Files\Java\jdk1.8.0_361"
set "JRE_HOME=%JAVA_HOME%\jre"

REM Set paths
set "PROJECT=C:\Users\muham\Documents\NetBeansProjects\Deploy"
set "TOMCAT=C:\Users\muham\Documents\NetBeansProjects\JAR FOLDER\apache-tomcat-9.0.112"
set "APP=Deploy"

echo [1/4] Stopping Tomcat...
taskkill /f /im java.exe >nul 2>&1
timeout /t 2 >nul

echo [2/4] Cleaning old deployment...
rmdir /s /q "%TOMCAT%\webapps\%APP%" 2>nul
del "%TOMCAT%\webapps\%APP%.war" 2>nul

echo [3/4] Copying new application...
xcopy "%PROJECT%\build\web\*" "%TOMCAT%\webapps\%APP%\" /E /Y /I

echo [4/4] Starting Tomcat...
cd /d "%TOMCAT%\bin"
set "CATALINA_HOME=%TOMCAT%"
set "CATALINA_BASE=%TOMCAT%"
call startup.bat

timeout /t 8 >nul

echo ============================================
echo  SUCCESS! Application deployed.
echo  
echo  Open browser to:
echo  http://localhost:8080/Deploy/
echo ============================================
echo.
pause