配合 Obsidian 使用的 Agent Skills。

这些技能遵循 [Agent Skills 规范](https://agentskills.io/specification)，因此可与任何支持技能的智能体配合使用，包括 Claude Code、Claude、ChatGPT、Antigravity、Cursor、GitHub Copilot、Grok Bot、Hermes Agent、Kiro、Muse、OpenClaw、OpenCode 以及[许多其他智能体](https://agentskills.io/clients)。

## 安装

Obsidian 是 Claude、ChatGPT、Dots、Antigravity、Cursor、Grok Bot、Hermes、Kiro 和 OpenClaw 的官方插件。大多数其他智能体可以从 GitHub 安装这些技能。

### Claude

从 Claude 官方插件目录添加 [Obsidian](https://claude.ai/customize/plugins/id/a38fa062-ebd3-48e0-9a0a-1875a6e94ad5%40anthropic-plugin-directory)。

对于 Claude Code CLI，请使用：

```sh
claude plugin marketplace add obsidianmd/obsidian-skills
claude plugin install obsidian@obsidian-skills
```

在 Claude Code 会话中：

```sh
/plugin marketplace add obsidianmd/obsidian-skills
/plugin install obsidian@obsidian-skills
```

日后获取新技能，请运行 `claude plugin update obsidian@obsidian-skills`。

### ChatGPT

从 ChatGPT 插件目录添加 [Obsidian](https://chatgpt.com/plugins/plugins_6aee4fde227881919d61b034b1c31096)。该插件可在 ChatGPT、Codex 和 Dots 中使用。

也可以从本仓库安装：

```sh
codex plugin marketplace add obsidianmd/obsidian-skills
```

然后从 Codex 或 ChatGPT 桌面应用的插件目录中安装 Obsidian。

### Antigravity

从 Antigravity Marketplace 安装 [Obsidian](https://antigravity.google/docs/marketplace/?plugin=obsidian#browse-marketplace-plugins)，或运行：

```sh
agy plugin install obsidian@antigravity-plugins-partners
```

### Grok Bot

打开 [Obsidian for Grok Bot](https://x.ai/bot/plugin/88871845)，并选择 **Add to Grok Bot**。

### Muse

请 Muse 从 https://github.com/obsidianmd/obsidian-skills 安装这些技能。

Muse 运行在 Meta 的云端，因此 `obsidian-cli` 技能无法在那里使用。如果你在 Muse 中使用 Obsidian Headless，你需要在 Meta 的云端登录并同步你的仓库（vault）。

### Cursor

从 Cursor Marketplace 安装 [Obsidian](https://cursor.com/marketplace/obsidian)。

### Hermes Agent

从 Hermes Marketplace 安装 [Obsidian](https://hermes-agent.nousresearch.com/marketplace/obsidian)，或运行：

```sh
hermes plugins install obsidian
```

### Kiro

```sh
kiro-cli powers install obsidian
```

### OpenClaw

使用 OpenClaw CLI 从 ClawHub 安装 [Obsidian](https://clawhub.ai/obsidian/plugins/obsidian)：

```sh
openclaw plugins install @obsidian/obsidian
```

### GitHub Copilot、OpenCode 和其他智能体

使用 [npx skills](https://github.com/vercel-labs/skills) 安装，它会询问要安装到哪些智能体中：

```sh
npx skills add https://github.com/obsidianmd/obsidian-skills
```

手动安装时，将 `plugins/obsidian/skills/` 中的文件夹复制到你的智能体的技能文件夹中，例如 GitHub Copilot 的 `~/.copilot/skills/`。

## 发布维护

使用以下命令更新每个清单文件中的插件版本：

```sh
./scripts/bump.sh patch
```

该脚本也接受 `major`、`minor`，或像 `1.1.0` 这样的明确版本号。

Gemini CLI 从最新的 GitHub 发布版安装，因此每个版本都要发布一个发布版，并以版本号打标签。随后 `Gemini release archive` 工作流会附加 `obsidian-gemini.tar.gz`，其中包含技能的真实副本。不要向发布版附加其他文件，因为 Gemini CLI 只有在恰好有一个文件时才会选取该文件；否则它会回退到源码压缩包，而源码压缩包中没有 Gemini 清单。要在本地构建该压缩包，请运行 `./scripts/package-gemini.sh`。

`ClawHub release` 工作流会在你发布 GitHub 发布版时，将带标签的插件发布到 ClawHub。要发布已有的发布版，请手动运行该工作流并输入其标签。

## 技能

| 技能                                                           | 说明                                                                                                                                                                                       |
| -------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| [obsidian-markdown](plugins/obsidian/skills/obsidian-markdown) | 创建和编辑 [Obsidian Flavored Markdown](https://help.obsidian.md/obsidian-flavored-markdown)（`.md`），支持 wikilinks、嵌入、callouts、属性以及其他 Obsidian 专属语法                       |
| [obsidian-bases](plugins/obsidian/skills/obsidian-bases)       | 创建和编辑 [Obsidian Bases](https://help.obsidian.md/bases/syntax)（`.base`），支持视图、过滤器、公式和汇总                                                                               |
| [json-canvas](plugins/obsidian/skills/json-canvas)             | 创建和编辑 [JSON Canvas](https://jsoncanvas.org/) 文件（`.canvas`），支持节点、边、分组和连接                                                                                             |
| [obsidian-cli](plugins/obsidian/skills/obsidian-cli)           | 通过 [Obsidian CLI](https://help.obsidian.md/cli) 与 Obsidian 仓库交互，包括插件和主题开发                                                                                                 |
| [obsidian-headless](plugins/obsidian/skills/obsidian-headless) | 使用 [Obsidian Headless](https://help.obsidian.md/headless) 从命令行同步和发布仓库，无需桌面应用                                                                                           |
| [defuddle](plugins/obsidian/skills/defuddle)                   | 使用 [Defuddle](https://github.com/kepano/defuddle) 从网页中提取干净的 Markdown，去除杂乱内容以节省 token                                                                                 |
| [knap](plugins/obsidian/skills/knap)                           | 使用 [Knap](https://github.com/obsidianmd/knap) 从 JSON 或 CSV 数据渲染 Markdown 模板，包括批量生成文件                                                                                   |
