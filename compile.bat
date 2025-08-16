@echo off
echo 正在编译Java文件...

:: 创建目标目录
if not exist target\classes mkdir target\classes

:: 编译所有Java文件
javac -d target/classes src/main/java/*.java

if %ERRORLEVEL% == 0 (
    echo 编译成功！
    echo 现在可以运行 start_server.bat 启动服务器
    echo 或运行 start_client.bat 启动客户端
) else (
    echo 编译失败，请检查错误信息
)

pause