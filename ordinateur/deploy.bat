@echo off
setlocal

set "APP_NAME=ordinateur"
set "SRC_DIR=src\main"
set "WEB_DIR=src\main\webapp"
set "BUILD_DIR=build"
set "LIB_DIR=lib"
set "TOMCAT_WEBAPPS=D:\xampp\tomcat\webapps"

if exist "%BUILD_DIR%" rd /s /q "%BUILD_DIR%"
mkdir "%BUILD_DIR%\WEB-INF\classes"
mkdir "%BUILD_DIR%\WEB-INF\lib"

dir /b /s "%SRC_DIR%\*.java" > sources.txt

javac -cp "%LIB_DIR%\servlet-api.jar;%LIB_DIR%\postgresql-42.7.3.jar;%LIB_DIR%\gson-2.11.0.jar" -d "%BUILD_DIR%\WEB-INF\classes" @sources.txt
if errorlevel 1 (
    echo Erreur de compilation
    del /f /q sources.txt
    exit /b 1
)

del /f /q sources.txt

xcopy /e /y "%WEB_DIR%\*" "%BUILD_DIR%\" >nul
copy /y "%LIB_DIR%\postgresql-42.7.3.jar" "%BUILD_DIR%\WEB-INF\lib\" >nul
copy /y "%LIB_DIR%\gson-2.11.0.jar" "%BUILD_DIR%\WEB-INF\lib\" >nul

pushd "%BUILD_DIR%"
jar -cvf "%APP_NAME%.war" *
if errorlevel 1 (
    echo Erreur lors de la creation du WAR
    popd
    exit /b 1
)
popd

copy /y "%BUILD_DIR%\%APP_NAME%.war" "%TOMCAT_WEBAPPS%\" >nul

echo.
echo Deploiement termine.
echo Redemarre Tomcat si necessaire.
endlocal
