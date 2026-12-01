@echo off
REM 复制本文件为 config.local.bat 再填写。config.local.bat 不会被提交到 git。
REM 你的仓库，格式：用户名/仓库名
set XIAODOU_REPO=YOUR_GITHUB_NAME/xiaodou-codes
REM 只开了这个仓库 Contents 读写权限的 fine-grained token
set GITHUB_TOKEN=github_pat_在这里粘贴
REM 用哪个浏览器：msedge（默认，Windows 自带）或 chrome
set BROWSER_CHANNEL=msedge
