# Dusk Violet for OpenChamber

> 低饱和暗紫 × 玫瑰紫 × 橄榄绿的「暮色」主题，为 [OpenChamber](https://github.com/openchamber/openchamber) Web 端打造。包含**原生深/浅两套主题**与**完整紧凑排版样式**，一条命令即可在新环境安装。

- 适配版本：OpenChamber Web **2.11.0**（内置 OpenCode 2.6.4）
- 主题包格式：官方 `.octheme`（内置于 zip 的 JSON 主题）+ 粉碎性/排版补充样式表 `styles.css`
- 许可：MIT

---

## 效果预览

| 深色 · Dusk Violet | 浅色 · Dusk Violet Light |
|---|---|
| ![深色概览](docs/screenshots/dark-overview.png) | ![浅色概览](docs/screenshots/light-top.png) |

更多截图见 [`docs/screenshots/`](docs/screenshots/)：

- 深色：[顶部](docs/screenshots/dark-top.png)、[中部](docs/screenshots/dark-middle.png)、[底部](docs/screenshots/dark-bottom.png)、[默认概览](docs/screenshots/dark-overview.png)
- 浅色：[顶部](docs/screenshots/light-top.png)、[中部](docs/screenshots/light-middle.png)、[底部](docs/screenshots/light-bottom.png)

---

## 主题特点

### 1）配色（双层色板）

| 角色 | 深色 Dusk Violet | 浅色 Dusk Violet Light |
|---|---|---|
| 画布背景 | `#17141f` | `#f4f1f7` |
| 主文字 | `#ded6e3` | `#2f2a37` |
| 主色（强调） | `#802e54` | `#802e54` |
| 用户气泡底 / 边 | `#2a1828` / `#802e54` | `#f7e3ec` / `#802e54` |
| AI 气泡边（橄榄绿） | `#647145` | `#647145` |
| 标题栏 / 侧栏 | `#1c1826` / `#14111d` | `#f4f1f7` / `#efeaf4` |
| 输入框底 / 边 | `#1e1a28` / `#802e54` | `#f6f4e7` / `#d4d2b8` |
| 行内代码 | `#c9a86a` | `#7a5a1e` |
| 链接 | `#c07a9e` | `#802e54` |
| 状态成功色 | `#647145` | `#647145` |

完整色板（syntax highlight、status、selection 等）见 `src/dusk-violet-dark.json` 与 `src/dusk-violet-light.json`。

### 2）排版与交互细节（由 `styles.css` 提供）

| 项目 | 取值 |
|---|---|
| 聊天区顶部标题栏 | 44px |
| 聊天列左右留白 | 12px / 12px |
| 相邻消息间距 | 10px |
| 用户气泡 | **左对齐**、直角（0 圆角）、1px 玫瑰紫边框、内边距 6×10、行高 1.45 |
| 用户「…」操作按钮 | 与气泡同一行右侧、间距 4px、热区 26×26 |
| AI 回复气泡 | 直角、1px 橄榄绿边框、内边距 8×12、单层无重影 |
| AI 正文行高 | 1.45（约 23.2px / 16px 字） |
| AI 底部模型信息行 | 22px |
| 长消息宽度 | `calc(100% - 30px)`，避免右侧大片留白 |
| 底部输入框 | 空闲与聚焦统一高度 121px（空态可点整块区域，不死区） |
| 输入框图标按钮 | 44×44 触控热区（发送圆底 34px） |
| 深/浅两套 | 浅色模式有独立变量集，不会出现深底深字 |

---

## 仓库结构

```
dusk-violet-theme/
├── src/
│   ├── dusk-violet-dark.json      # 深色原生主题（官方主题 JSON）
│   └── dusk-violet-light.json     # 浅色原生主题
├── dist/
│   ├── dusk-violet-dark.octheme   # 可拖入外观页安装的主题包
│   └── dusk-violet-light.octheme
├── styles.css                     # 完整排版样式表（原生主题无法覆盖的部分）
├── install.sh                     # 一键安装脚本
├── docs/screenshots/              # 效果截图
├── LICENSE
└── README.md
```

---

## 前置条件

- 已安装并运行 **OpenChamber Web 2.11.x**（`npm i -g @openchamber/web` 或 `npx @openchamber/web`）
- Linux / macOS / WSL（Windows 可先装 Git Bash）
- 已安装 `node`（用于自动改写 `dist/index.html`）
- 已安装 `curl`（远程执行脚本时需要）
- 仅安装原生配色不需要 `node`/`curl`，直接复制两个 JSON 即可

---

## 一键安装

### 方式 A：远程一行命令（推荐）

```sh
curl -fsSL https://raw.githubusercontent.com/igoodone/dusk-violet-theme/main/install.sh | sh
```

> 国内网络访问 raw.githubusercontent.com 慢时可用镜像：
> ```sh
> curl -fsSL https://ghfast.top/https://raw.githubusercontent.com/igoodone/dusk-violet-theme/main/install.sh | sh
> ```

### 方式 B：克隆仓库后安装

```sh
git clone https://github.com/igoodone/dusk-violet-theme.git
cd dusk-violet-theme
sh install.sh
```

### 脚本做了什么

1. 将 `dusk-violet-dark.json`、`dusk-violet-light.json` 写入 `~/.config/openchamber/themes/`（权限 600，OpenChamber 约 2 秒内热加载）。
2. 自动探测已安装的 `@openchamber/web` 目录（支持全局 npm、`nvm`、`npm root -g`、Homebrew 等路径）。
3. 把 `styles.css` 复制为 `<web>/dist/dusk-violet.css`，并在 `<web>/dist/index.html` 的 `</head>` 前插入带标记的 `<link rel="stylesheet">`。
4. 探测本地 OpenChamber 端口，提示刷新页面。

脚本**幂等**：`dist/index.html` 里用 `<!-- dusk-violet:start -->…<!-- dusk-violet:end -->` 标记，重复执行只会替换，不会重复插入。**无需重启服务**，刷新浏览器即可。

### 可选环境变量

| 变量 | 默认值 | 说明 |
|---|---|---|
| `OPENCHAMBER_CONFIG_DIR` | `$XDG_CONFIG_HOME/openchamber` 或 `~/.config/openchamber` | 自定义配置目录 |
| `OPENCHAMBER_WEB_DIR` | 自动探测 | 直接指定 `@openchamber/web` 包路径 |
| `OPENCHAMBER_PORT` | `3000` | 脚本末尾探活用的端口 |
| `DUSK_VIOLET_REPO` | `igoodone/dusk-violet-theme` | 远程执行时拉取文件的 `owner/repo` |
| `DUSK_VIOLET_REF` | `main` | 远程执行时拉取的分支 / tag |

示例：

```sh
OPENCHAMBER_WEB_DIR=/root/.nvm/versions/node/v24.24.0/lib/node_modules/@openchamber/web \
OPENCHAMBER_PORT=8080 \
sh install.sh
```

### 安装完成后

1. 刷新 OpenChamber 页面（首次或升级后建议强刷 / 重新打开）。
2. 打开 **Settings → Appearance**：
   - 深色：Color mode 选 `Dark`，主题列表选 **Dusk Violet**
   - 浅色：Color mode 选 `Light`，主题列表选 **Dusk Violet Light**
3. 选中后立即生效，偏好保存到 `~/.config/openchamber/preferences.json`。

---

## 只安装原生主题包（不要紧凑排版）

如果只想用原生配色、保留 OpenChamber 默认布局：

**图形界面**：从 [`dist/`](dist/) 下载 `dusk-violet-dark.octheme` / `dusk-violet-light.octheme`，拖入 **Settings → Appearance** 的主题列表区域，按提示确认安装。

**命令行**：

```sh
mkdir -p ~/.config/openchamber/themes
curl -fsSL https://raw.githubusercontent.com/igoodone/dusk-violet-theme/main/src/dusk-violet-dark.json \
  -o ~/.config/openchamber/themes/dusk-violet-dark.json
curl -fsSL https://raw.githubusercontent.com/igoodone/dusk-violet-theme/main/src/dusk-violet-light.json \
  -o ~/.config/openchamber/themes/dusk-violet-light.json
```

---

## 手动安装 `styles.css`

若脚本没找到 `@openchamber/web`，或你只想手改：

1. 找到包目录，例如 `npm root -g` 下的 `@openchamber/web`。
2. 复制样式表：
   ```sh
   cp styles.css "$(npm root -g)/@openchamber/web/dist/dusk-violet.css"
   ```
3. 编辑 `<web>/dist/index.html`，在 `</head>` 前加：
   ```html
   <link rel="stylesheet" href="/dusk-violet.css?v=1.0.2" data-dusk-violet="true" />
   ```
4. 刷新页面。

---

## 卸载

```sh
# 1. 删除原生主题
rm -f ~/.config/openchamber/themes/dusk-violet-dark.json \
      ~/.config/openchamber/themes/dusk-violet-light.json

# 2. 删除注入样式（web 目录按实际路径替换）
WEB="$(npm root -g)/@openchamber/web"
rm -f "$WEB/dist/dusk-violet.css"
sed -i.bak '/<!-- dusk-violet:start -->/,/<!-- dusk-violet:end -->/d' "$WEB/dist/index.html"
```

再在 **Settings → Appearance** 里切回其他主题即可。

---

## 工作原理

OpenChamber 的外观系统分两层，本主题也对应分两层交付：

### 第一层：原生主题（`.octheme` / 主题 JSON）

OpenChamber 官方主题只接受**取值**，不接受任意 CSS。它支持：

- `colors.*`：主色、表面、交互、聊天、Markdown、状态、语法高亮（`base` / `light` / `dark`）
- `parts.*`：标题栏、侧栏、聊天画布、用户消息气泡（底色/前景/边框/强调边/圆角）、输入框、会话选中行

主题包本质是一个 zip，里面放一个 `<id>.json`。放入 `~/.config/openchamber/themes/` 即被自动加载，也可通过外观页拖入安装。

### 第二层：排版补充样式（`styles.css`）

原生主题**做不到**的细节，通过把 `styles.css` 放进 `@openchamber/web/dist/` 并在 `index.html` 引入实现（不经过反向代理，纯前端静态样式）：

| `styles.css` 节 | 解决的问题 |
|---|---|
| 1 用户消息气泡 | 单层直角气泡、玫红边框、内文字色、压掉重影 |
| 2 AI 回复气泡 | 仅对 AI 消息生成橄榄绿直角气泡（`:not(:has([data-user-message-bubble]))`） |
| 3 正文排版 | 仅 AI 消息的紧凑行高 1.45 与段落间距 |
| 4 消息间距与聊天列 | 列左右 12px、消息顶距 10px |
| 5 用户消息布局 | 气泡左对齐、「…」按钮与气泡同行右侧 |
| 6 AI 底部模型信息行 | 压缩到 22px |
| 7 顶部标题栏 | 标题栏 44px、去掉首条消息上方大块空白 |
| 8 浅色主题变量集 | 修复浅色下深底深字、代码/表格配色 |
| 9 移动端输入框 | 空闲/聚焦统一 121px，空态整块可点（无死区） |
| 10 输入框按钮 | 图标按钮 44×44 触控热区、发送圆底 34px |

> 已知坑：原生主题的 `parts.userMessage.corners` 会在运行时写入 `:root [data-theme-part="user-message"] !important`（特异性 0,2,0），高于普通 `[data-user-message-bubble]` 规则。`styles.css` 第 1 节用 `html [data-user-message-bubble][data-theme-part="user-message"]` 以更高特异性把四角显式压回 0，保证直角不被原生圆角覆盖。

---

## 常见问题

**Q：装完刷新没变化？**
A：确认在 Settings → Appearance 里选中了 Dusk Violet / Dusk Violet Light，并确认 `dist/index.html` 已包含 `dusk-violet.css` 的 `<link>`。浏览器有缓存时强刷或重新打开页面。

**Q：升级 `@openchamber/web` 后样式丢了？**
A：升级会重写 `dist/`，重新执行一次 `sh install.sh` 即可恢复。

**Q：能不能只要配色、不要左对齐/121px 输入框等改造？**
A：可以，只复制 `src/*.json` 到主题目录（或用 `.octheme` 包），跳过 `install.sh` 的第 2 步。

**Q：主题里 `corners` 是 `round`，但截图气泡是直角？**
A：原生层 `corners: "round"` 是合法取值，保证主题自身可在 App 内单独使用；直角由 `styles.css` 逐属性覆盖，两者不冲突。

**Q：支持手机端 / 其他屏幕宽度？**
A：样式按移动端优先调校（390×844 实测），桌面端同样生效，布局以 OpenChamber 响应式结构为准。

**Q：有没有 `.octheme` 版本号约定？**
A：`metadata.version` 当前为 `1.0.2`，与 `install.sh` 的 `VERSION`、`index.html` 查询参数保持一致。

---

## 开发与验证

- 修改 `styles.css` 后无需重新打包，重新执行 `install.sh` 或手动复制即可。
- 修改 `src/*.json` 后重新生成 `.octheme` 包（本质是 zip，内含同名 JSON），并按需递增 `metadata.version` 与 `install.sh` 中的 `VERSION`。
- 建议验证：390×844 手机视口下检查标题栏 44px、列留白 12px、消息间距 10px、用户气泡 x=12 直角、AI 气泡直角、输入框 121px、按钮 44×44，深/浅两套均无 JS 报错。

---

## License

[MIT](LICENSE) © igoodone · 配色与布局源于暮色采样（暗紫 `#17141f` / 玫瑰紫 `#802e54` / 橄榄绿 `#647145`）
