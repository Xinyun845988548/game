@echo off
echo 正在启动游戏...

REM 检查是否安装了Java
where java >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Java未安装或未添加到系统路径中。
    echo 请安装Java并确保其添加到系统路径中。
    echo 可以从 https://www.oracle.com/java/technologies/javase-downloads.html 下载Java。
    goto :EOF
)

REM 检查JAR文件是否存在
if not exist "target\easter-egg-game-1.0-SNAPSHOT.jar" (
    echo 游戏JAR文件不存在。
    echo 请先运行 build.bat 构建游戏。
    goto :EOF
)

REM 运行游戏
echo 正在尝试运行游戏JAR文件...
java -jar target\easter-egg-game-1.0-SNAPSHOT.jar 2>&1

echo.
if %ERRORLEVEL% NEQ 0 (
    echo 游戏运行出错，错误代码：%ERRORLEVEL%
    echo 如果看到 "NoClassDefFoundError" 或 "ClassNotFoundException"，
    echo 说明JAR文件可能未正确打包或缺少依赖项。
    echo 请尝试重新运行 build.bat 构建游戏。
)

echo.
echo 按任意键继续...
pause >nul