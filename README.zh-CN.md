用于 Obsidian 的 Agent Skills。
*[English](README.md) · [简体中文](README.zh-CN.md)*

这些技能遵循 [Agent Skills 规范](https://agentskills.io/specification)，因此可与任何支持技能的智能体配合使用，包括 Claude Code、Claude、ChatGPT、Antigravity、Cursor、GitHub Copilot、Grok Bot、Hermes Agent、Kiro、Muse、OpenClaw、OpenCode，以及[更多客户端](https://agentskills.io/clients)。

## 安装

Obsidian 是 Claude、ChatGPT、Dots、Antigravity、Cursor、Grok Bot、Hermes、Kiro 和 OpenClaw 的官方插件。其他大多数智能体可从 GitHub 安装这些技能。

### Claude

从 Claude 官方插件目录添加 [Obsidian](https://claude.ai/customize/plugins/id/a38fa062-ebd3-48e0-9a0a-1875a6e94ad5%40anthropic-plugin-directory)。

在 Claude Code CLI 中执行：

```sh
claude plugin marketplace add obsidianmd/obsidian-skills
claude plugin install obsidian@obsidian-skills
```

在 Claude Code 会话内执行：

```sh
/plugin marketplace add obsidianmd/obsidian-skills
/plugin install obsidian@obsidian-skills
```

后续获取新技能，运行 `claude plugin update obsidian@obsidian-skills`。

### ChatGPT

从 ChatGPT 插件目录添加 [Obsidian](https://chatgpt.com/plugins/plugins_6aee4fde227881919d61b034b1c31096)。该插件可在 ChatGPT、Codex 和 Dots 中使用。

若改从本仓库安装：

```sh
codex plugin marketplace add obsidianmd/obsidian-skills
```

然后在 Codex 或 ChatGPT 桌面应用的插件目录中安装 Obsidian。

### Antigravity

从 Antigravity 市场安装 [Obsidian](https://antigravity.google/docs/marketplace/?plugin=obsidian#browse-marketplace-plugins)，或运行：

```sh
agy plugin install obsidian@antigravity-plugins-partners
```

### Grok Bot

打开 [Obsidian for Grok Bot](https://x.ai/bot/plugin/88871845)，选择 **Add to Grok Bot**。

### Muse

让 Muse 从 https://github.com/obsidianmd/obsidian-skills 安装这些技能。

Muse 运行在 Meta 的云环境中，因此 `obsidian-cli` 技能在那里不可用。若在 Muse 中使用 Obsidian Headless，需在 Meta 云中登录并同步你的仓库（vault）。

### Cursor

从 Cursor 市场安装 [Obsidian](https://cursor.com/marketplace/obsidian)。

### Hermes Agent

从 Hermes 市场安装 [Obsidian](https://hermes-agent.nousresearch.com/marketplace/obsidian)，或运行：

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

### GitHub Copilot、OpenCode 及其他智能体

使用 [npx skills](https://github.com/vercel-labs/skills) 安装，它会询问要安装到哪些智能体：

```sh
npx skills add https://github.com/obsidianmd/obsidian-skills
```

也可手动安装：将 `plugins/obsidian/skills/` 下的文件夹复制到你所用智能体的 skills 目录，例如 GitHub Copilot 的 `~/.copilot/skills/`。

## 版本维护

用下面的命令更新所有 manifest 中的插件版本：

```sh
./scripts/bump.sh patch
```

该脚本还接受 `major`、`minor`，或像 `1.1.0` 这样的明确版本号。

Gemini CLI 会从最新的 GitHub release 安装，因此每个版本都需要发布一次 release，并以版本号打标签。随后 `Gemini release archive` 工作流会附带 `obsidian-gemini.tar.gz`，其中包含技能的真实副本。不要给 release 附加其他文件，因为 Gemini CLI 只有在恰好存在一个文件时才会选择该文件；否则会回退到源码归档，而源码归档没有 Gemini manifest。要在本地构建该归档，运行 `./scripts/package-gemini.sh`。

当你发布 GitHub release 时，`ClawHub release` 工作流会把已打标签的插件发布到 ClawHub。若要发布一个已有的 release，手动运行该工作流并输入其标签。

## 技能

| 技能                                                          | 说明                                                                                                                                                                                |
| -------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| [obsidian-markdown](plugins/obsidian/skills/obsidian-markdown) | 创建和编辑 [Obsidian 风格 Markdown](https://help.obsidian.md/obsidian-flavored-markdown)（`.md`），支持 wikilinks、嵌入、callouts、属性及其他 Obsidian 特有语法 |
| [obsidian-bases](plugins/obsidian/skills/obsidian-bases)       | 创建和编辑 [Obsidian Bases](https://help.obsidian.md/bases/syntax)（`.base`），支持视图、筛选、公式和汇总                                                             |
| [json-canvas](plugins/obsidian/skills/json-canvas)             | 创建和编辑 [JSON Canvas](https://jsoncanvas.org/) 文件（`.canvas`），支持节点、边、分组和连接                                                                        |
| [obsidian-cli](plugins/obsidian/skills/obsidian-cli)           | 通过 [Obsidian CLI](https://help.obsidian.md/cli) 与 Obsidian 仓库交互，包括插件与主题开发                                                                  |
| [obsidian-headless](plugins/obsidian/skills/obsidian-headless) | 使用 [Obsidian Headless](https://help.obsidian.md/headless) 在命令行同步和发布仓库，无需桌面应用                                                         |
| [defuddle](plugins/obsidian/skills/defuddle)                   | 使用 [Defuddle](https://github.com/kepano/defuddle) 从网页提取干净的 markdown，去除杂乱内容以节省 token                                                                |
| [knap](plugins/obsidian/skills/knap)                           | 使用 [Knap](https://github.com/obsidianmd/knap) 从 JSON 或 CSV 数据渲染 Markdown 模板，包括批量生成文件                                                          |
