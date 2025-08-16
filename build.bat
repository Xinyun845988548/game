@echo off
echo 正在构建游戏...

REM 检查是否安装了Maven
where mvn >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Maven未安装或未添加到系统路径中。
    echo 请安装Maven并确保其添加到系统路径中。
    echo 可以从 https://maven.apache.org/download.cgi 下载Maven。
    goto :EOF
)

REM 检查是否安装了Java
where java >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Java未安装或未添加到系统路径中。
    echo 请安装Java并确保其添加到系统路径中。
    echo 可以从 https://www.oracle.com/java/technologies/javase-downloads.html 下载Java。
    goto :EOF
)

REM 使用Maven构建项目
mvn clean package

if %ERRORLEVEL% NEQ 0 (
    echo 构建失败，请检查错误信息。
    goto :EOF
)

echo 构建成功！
echo 游戏JAR文件位于 target/easter-egg-game-1.0-SNAPSHOT.jar
echo.
echo 要运行游戏，请执行：
echo java -jar target/easter-egg-game-1.0-SNAPSHOT.jar

echo.
echo 按任意键继续...
pause >nul