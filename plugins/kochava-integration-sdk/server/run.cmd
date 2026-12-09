@echo off
rem Starts kochava-integration-sdk for this Windows machine: the plugin carries a build
rem for each CPU under server\windows-<arch>\. macOS and Linux use run beside this file.
set arch=amd64
if /i "%PROCESSOR_ARCHITECTURE%"=="ARM64" set arch=arm64
if /i "%PROCESSOR_ARCHITEW6432%"=="ARM64" set arch=arm64
"%~dp0windows-%arch%\kochava-integration-sdk.exe" %*
