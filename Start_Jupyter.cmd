@echo off
setlocal EnableExtensions DisableDelayedExpansion
pushd "%~dp0" || goto :folder_error
if not exist "requirements.txt" goto :requirements_error

set "VENV_PY=.venv\Scripts\python.exe"
set "READY_FILE=.venv\launcher-requirements.txt"
if exist "%VENV_PY%" goto :check_environment

echo Creating the Python environment for this project...
py -3.14 -V >nul 2>&1
if not errorlevel 1 goto :use_python314
py -3 -V >nul 2>&1
if not errorlevel 1 goto :use_py3
python -c "import sys; sys.exit(sys.version_info.major != 3)" >nul 2>&1
if errorlevel 1 goto :python_missing
python -m venv ".venv"
goto :after_create

:use_python314
py -3.14 -m venv ".venv"
goto :after_create

:use_py3
py -3 -m venv ".venv"

:after_create
if errorlevel 1 goto :setup_error
if not exist "%VENV_PY%" goto :setup_error

:check_environment
"%VENV_PY%" -V
if errorlevel 1 goto :environment_error
if not exist "%READY_FILE%" goto :install_packages
fc /b "requirements.txt" "%READY_FILE%" >nul 2>&1
if errorlevel 1 goto :install_packages
"%VENV_PY%" -c "import notebook" >nul 2>&1
if not errorlevel 1 goto :launch

:install_packages
echo Checking the packages listed in requirements.txt...
"%VENV_PY%" -m pip install --disable-pip-version-check -r "requirements.txt"
if errorlevel 1 goto :setup_error
copy /y /b "requirements.txt" "%READY_FILE%" >nul
if errorlevel 1 goto :setup_error

:launch
echo Starting Jupyter Notebook. Keep this window open while you work.
"%VENV_PY%" -m notebook
if errorlevel 1 goto :launch_error
popd
exit /b 0

:folder_error
echo Could not open the folder containing this launcher.
pause
exit /b 1

:requirements_error
echo Place this launcher next to requirements.txt in the extracted project folder.
goto :failed

:python_missing
echo Install Python 3 for Windows, then double-click this file again.
echo This project was run with Python 3.14.7.
goto :failed

:environment_error
echo The existing .venv could not start. If it was copied from another PC,
echo close Jupyter, move .venv out of this folder, and run this file again.
goto :failed

:setup_error
echo Setup did not finish. Check the message above and run this file again.
goto :failed

:launch_error
echo Jupyter has stopped. Check the message above.

:failed
popd
pause
exit /b 1
