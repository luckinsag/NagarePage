@echo off
chcp 65001 >nul
echo 正在准备上传代码...

REM 尝试将常见的 Git 安装路径添加到临时环境变量中
set PATH=%PATH%;C:\Program Files\Git\cmd;C:\Program Files\Git\bin;C:\Users\%USERNAME%\AppData\Local\Programs\Git\cmd

REM 检查 Git 是否可用
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [ERROR] 依然无法识别 'git' 命令。
    echo 请尝试重启您的编辑器（VS Code）或终端窗口，然后再次运行此脚本。
    echo.
    pause
    exit /b
)

echo Git 版本:
git --version
echo.

echo [1/5] 初始化仓库...
git init

echo [2/5] 添加文件...
git add .

echo [3/5] 提交更改...
git commit -m "Update: Mobile responsive optimization and fixes"

echo [4/5] 设置远程仓库...
git branch -M main
git remote add origin https://github.com/luckinsag/NagarePage.git
REM 确保远程地址正确（如果已存在）
git remote set-url origin https://github.com/luckinsag/NagarePage.git

echo [5/5] 推送到 GitHub...
echo 注意：如果弹出登录窗口，请配合登录。
git push -u origin main

echo.
if %errorlevel% equ 0 (
    echo [SUCCESS] 代码已成功上传！
) else (
    echo [ERROR] 上传过程中出现错误。
)
pause
