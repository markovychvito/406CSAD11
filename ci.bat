@echo off
setlocal

call mvn -B clean verify
if errorlevel 1 exit /b 1

if not exist target\hello.jar (
    echo Expected target\hello.jar after Maven build. 1>&2
    exit /b 1
)

powershell -NoProfile -Command "$output = [string]::Join([Environment]::NewLine, @(& java -jar target/hello.jar)); if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }; if ($output -cne 'Hello World') { [Console]::Error.WriteLine('Expected exact stdout Hello World'); exit 1 }"
if errorlevel 1 exit /b 1

echo Build and JAR output verified.
