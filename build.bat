@echo off
REM CI build script run by the Jenkins job Student-CI-Project.
REM Exit code 0 = build passed, 1 = build failed.

echo === CI Build Started ===
python --version
if errorlevel 1 (
    echo ERROR: Python was not found on the Jenkins agent's PATH
    exit /b 1
)

echo === Checking source files ===
dir /b
dir /b tests

echo === Running Application ===
python calculator.py
if errorlevel 1 (
    echo APPLICATION FAILED TO RUN
    exit /b 1
)

echo === Running Application Tests ===
python -m unittest discover -s tests -v
if errorlevel 1 (
    echo TESTS FAILED
    exit /b 1
)

echo === CI Build Completed Successfully ===
exit /b 0
