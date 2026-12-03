@echo off
REM Uso: executar.bat prato-cheio|eco-ponto|fauna-viva [--demo]
chcp 65001 > nul
if "%1"=="prato-cheio" set MAIN=br.faesa.pratocheio.Main
if "%1"=="eco-ponto" set MAIN=br.faesa.ecoponto.Main
if "%1"=="fauna-viva" set MAIN=br.faesa.faunaviva.Main
if "%MAIN%"=="" (
  echo Uso: executar.bat prato-cheio^|eco-ponto^|fauna-viva [--demo]
  exit /b 1
)
cd /d "%~dp0%1"
if not exist out mkdir out
dir /s /b src\*.java > fontes.txt
javac -encoding UTF-8 -d out @fontes.txt
del fontes.txt
java -Dfile.encoding=UTF-8 -Dstdout.encoding=UTF-8 -cp out %MAIN% %2
