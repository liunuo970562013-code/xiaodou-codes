# 小豆邀请码抓码站

社区收集的豆包「小豆」邀请码，来自 X 上的公开分享帖。**这不是豆包或字节跳动的官方网站。**

- 站点：https://liunuo970562013-code.github.io/xiaodou-codes/
- 数据：根目录的 `codes.json`，页面每 60 秒重新拉取

## 工作原理

```
run-patrol.bat（任务计划程序每 5 分钟跑一次）
  → scripts/collect_x.py   用已登录 X 的 Edge 打开搜索页，写出 posts.json
  → scripts/patrol.py      筛码、合并进 codes.json，通过 GitHub API 提交
  → GitHub Actions         自动部署到 GitHub Pages
```

## 部署步骤（Windows）

### 一、上线网站

1. 在 GitHub 新建一个**公开**仓库，名称为 `xiaodou-codes`，其他选项保持默认。
2. 在本文件夹里打开命令行，运行：
   `python scripts\configure.py 你的GitHub用户名`
3. 把整个文件夹上传到仓库。网页上传时，直接把文件夹里的全部内容拖进仓库页面，`.github` 文件夹也要带上。
4. 打开仓库的 **Settings → Pages**，**Source** 选 **GitHub Actions**。
5. 打开 **Actions** 标签页，等待「Deploy to GitHub Pages」变成绿勾。之后访问 `https://你的用户名.github.io/xiaodou-codes/` 就能看到网站。

### 二、准备 token

1. 打开 https://github.com/settings/personal-access-tokens ，选择 **Generate new token**（fine-grained）。
2. **Repository access** 选 *Only select repositories*，只勾选 `xiaodou-codes`。
3. **Permissions → Repository permissions → Contents** 选 **Read and write**，其他权限都不要开。
4. 复制 `config.local.example.bat`，改名为 `config.local.bat`，填入用户名和 token。这个文件已经写在 `.gitignore` 里，不会被上传。

### 三、本机抓码环境

```bat
pip install playwright
python scripts\patrol.py --self-test --codes-json codes.json
python scripts\collect_x.py --login
```

运行 `--login` 后会弹出 Edge 窗口，在里面登录你的 X 账号，看到首页时间线后回到命令行按回车。登录信息保存在 `%USERPROFILE%\.xiaodou-x-profile`。

试跑一轮，先不提交：

```bat
call config.local.bat
python scripts\collect_x.py --out posts.json --show
python scripts\patrol.py --posts posts.json --dry-run
```

确认输出没有问题后，正式跑一轮：

```bat
run-patrol.bat
```

运行结果写在 `logs\patrol.log`。网站几分钟后就会显示新数据。

### 四、每 5 分钟自动运行

```bat
schtasks /create /tn "XiaodouPatrol" /sc minute /mo 5 /tr "\"%CD%\run-patrol.bat\""
```

- 停止：`schtasks /delete /tn "XiaodouPatrol" /f`
- 立即运行一次：`schtasks /run /tn "XiaodouPatrol"`

## 注意

- **不要把间隔改得比 5 分钟更短。** X 对自动化很敏感，建议用小号登录。遇到登录墙、验证码或限流时，`collect_x.py` 会以退出码 2 停下本轮，等 30–60 分钟再试。如果掉了登录，重新运行 `--login`。
- 抓取依赖 X 页面结构。X 改版后如果一直读到 0 条，可以用 `--show` 打开窗口看看页面实际显示了什么。
- `codes.json` 字段说明：`status` 取值为 `maybe_available`（可能可用）、`maybe_used`（可能已用）、`confirmed_used`（已确认被用）。「我试过了，不能用」只保存在访客自己的浏览器里，不会写入 `codes.json`。
- 不要卖码，也不要收费代抢。

本项目基于 good1uck/xiaodou-codes 修改。
