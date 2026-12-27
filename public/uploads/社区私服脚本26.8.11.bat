@echo off
chcp 936
setlocal EnableDelayedExpansion

color B

:menu
chcp 936
cls
echo 请选择一个选项：(v2026.8.12)  — 社区私服脚本
echo.
echo.
echo 1. 添加私服
echo.
echo 2. 修复旧版游戏打开黑屏
echo.
echo 3. 更新脚本
echo.
echo ---------- 退出 ----------
echo.
echo 0. 退出脚本
echo.
echo 声明：此脚本已经可以外传使用！
echo.
set /p choice=选择一个选项(数字)，回车确认：
if "%choice%"=="1" goto server-menu
if "%choice%"=="2" goto DelAppData
if "%choice%"=="3" goto Update
if "%choice%"=="0" goto OUT

:server-menu
cls
echo 请选择一个选项：
echo.
echo.
echo 1. 添加本群方块北京私服【建议选择】
echo.
echo 2. 添加小黑香港私服
echo.
echo 3. 添加MAS, MEU, MNA私服
echo.
echo 4. 添加所有私服
echo.
echo 5. 删除私服
echo.
echo 0. 返回
echo.
echo 注意：
echo.
echo 添加私服时如果出现红色报错请向群友反馈
echo Windows 7 暂时无法使用脚本！（正在优化）
echo.
set /p choice=选择一个选项(数字)，回车确认：
if "%choice%"=="1" goto Fangkuai
if "%choice%"=="2" goto XiaoHei
if "%choice%"=="3" goto ModdedServer
if "%choice%"=="4" goto AllServer
if "%choice%"=="5" goto DelServer
if "%choice%"=="0" goto menu

:Fangkuai
cls
echo 正在添加社区私服，请稍等...
echo.
echo 私服文件路径：%Appdata%\..\LocalLow\Innersloth\Among Us\regionInfo.json
echo.
curl "https://api.amongusclub.cn/ServerInstall/sf-fk.json" -o "%Appdata%\..\LocalLow\Innersloth\Among Us\regionInfo.json"
IF %ERRORLEVEL% NEQ 0 (
    echo 下载失败
    pause
    goto server-menu
)
echo.
echo 添加完成！按任何按键即可退出。
echo.
pause
goto end

:XiaoHei
cls
echo 正在添加Niko私服，请稍等...
echo.
echo 私服文件路径：%Appdata%\..\LocalLow\Innersloth\Among Us\regionInfo.json
echo.
curl "https://api.amongusclub.cn/ServerInstall/sf-xiaohei.json" -o "%Appdata%\..\LocalLow\Innersloth\Among Us\regionInfo.json"
IF %ERRORLEVEL% NEQ 0 (
    echo 下载失败
    pause
    goto server-menu
)
echo.
echo 添加完成！按任何按键即可退出。
echo.
pause
goto end

:ModdedServer
cls
echo 正在添加miniduikboot Modded私服，请稍等...
echo.
echo 私服文件路径：%Appdata%\..\LocalLow\Innersloth\Among Us\regionInfo.json
echo.
curl "https://api.amongusclub.cn/ServerInstall/sf-modded.json" -o "%Appdata%\..\LocalLow\Innersloth\Among Us\regionInfo.json"
IF %ERRORLEVEL% NEQ 0 (
    echo 下载失败
    pause
    goto server-menu
)
echo.
echo 添加完成！按任何按键即可退出。
echo.
pause
goto end

:Aufun
cls
echo 正在添加诗雨阁私服，请稍等...
echo.
echo 私服文件路径：%Appdata%\..\LocalLow\Innersloth\Among Us\regionInfo.json
echo.
curl "https://api.amongusclub.cn/ServerInstall/sf-Aufun.json" -o "%Appdata%\..\LocalLow\Innersloth\Among Us\regionInfo.json"
IF %ERRORLEVEL% NEQ 0 (
    echo 下载失败
    pause
    goto server-menu
)
echo.
echo 添加完成！按任何按键即可退出。
echo.
pause
goto end

:AllServer
cls
echo 正在添加所有私服，请稍等...
echo.
echo 私服文件路径：%Appdata%\..\LocalLow\Innersloth\Among Us\regionInfo.json
echo.
curl "https://api.amongusclub.cn/ServerInstall/sf-AllServer.json" -o "%Appdata%\..\LocalLow\Innersloth\Among Us\regionInfo.json"
IF %ERRORLEVEL% NEQ 0 (
    echo 下载失败
    pause
    goto server-menu
)
echo.
echo 添加完成！按任何按键即可退出。
echo.
pause
goto end

:DelServer
cls
echo 正在删除私服文件 "regionInfo.json" ，请稍等...
del "%Appdata%\..\LocalLow\Innersloth\Among Us\regionInfo.json"
IF %ERRORLEVEL% NEQ 0 (
    echo 删除失败
    pause
    goto server-menu
)
echo 删除完成！
pause
goto end

:DelAppData
cls
echo.
echo.
echo 正在下载旧版本游戏设置(游戏打开后可能出现问题，请手动切换中文重启游戏)
echo.
echo 确定请按回车
timeout /T -1
cls
echo 正在下载  settings.amogus  请稍等...
echo.
curl "https://api.amongusclub.cn/ServerInstall/settings.amongus" -o "%Appdata%\..\LocalLow\Innersloth\Among Us\settings.amogus"
IF %ERRORLEVEL% NEQ 0 (
    echo 下载失败
    pause
    goto menu
)
echo.
pause
goto end

:Update
cls
set "batchPath=%~f0"
set "newBatchName=update.temp.bat"
set "newBatchPath=%TEMP%\%newBatchName%"
echo 当前目录为%~dp0% 
echo.
echo 正在自动更新脚本...请稍后...
echo.
timeout /T 1
echo.
cls
echo 正在自动更新脚本...请稍后...（2025）
echo.
echo 正在从服务器 "amongusclub.cn" 下载脚本 %newBatchName% 到 %TEMP%\%newBatchName%
echo.
curl https://api.amongusclub.cn/ServerInstall/update.bat -o "%newBatchPath%"
IF %ERRORLEVEL% NEQ 0 (
    echo 自动更新失败
    pause
    goto menu
)
echo.
echo 替换新脚本...
echo.
timeout /T 1
cls
move /y "%newBatchPath%" "%batchPath%" && goto menu

:end
cls
echo 是否继续？
echo.
echo.
echo 1. 返回菜单
echo.
echo 0. 退出脚本
echo.
echo.
set /p choice=选择一个选项(数字) , 回车确认：
if "%choice%"=="1" goto menu
if "%choice%"=="0" goto OUT

:OUT