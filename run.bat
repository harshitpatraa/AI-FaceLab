@echo off

set PATH=%PATH%;C:\Users\Harshit\Deepfake_Project\venv\Lib\site-packages\nvidia\cublas\bin
set PATH=%PATH%;C:\Users\Harshit\Deepfake_Project\venv\Lib\site-packages\nvidia\cudnn\bin

call venv\Scripts\activate

python run.py

pause