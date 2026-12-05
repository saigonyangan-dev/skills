# skills

给 DeepSeek Harness（DSH）、X6 Harness（DSH 的桌面发行版），以及 Claude Code、Codex 用的 agent 技能仓库。

装进 DSH 之后，技能列表里只出现一个技能：`ui-design-workflow`。8 套上游设计规范都放在它的 `references/` 里，按步骤读取，不会各自出现在列表里。

## 这个仓库是什么

`ui-design-workflow` 是一条 UI 设计全流程：做界面、出设计图、改版或审查 UI 时使用。它按这个顺序读对应规范：

1. `product-design`：先想清楚每个画面要让用户完成什么、有哪些状态、误操作怎么撤回
2. `frontend-design`：定审美方向，避开模板化的「AI 味」
3. `ui-ux-pro-max`：用搜索脚本查风格、配色、字体（附 Windows 中文字体建议，微软雅黑 UI 优先）
4. 实现或出设计图：`ui-design` 的 Build 模式；需要动效时读 `ui-animation`
5. 审查：`web-interface-guidelines` → `typography-audit` → `ui-design` 的 Audit 模式
6. 验收：`ui-verification` 截图和浏览器探测（中英文、100% / 125% / 150% 缩放）

上游文件夹里的 `SKILL.md` 去掉了开头的 frontmatter（原样保存在同目录的 `UPSTREAM-FRONTMATTER.yaml`），正文没改。这样即使有工具递归扫描，也不会把它们当成独立技能。

## 技能列表

| 技能 | 目录 | 做什么 |
|---|---|---|
| `ui-design-workflow` | `skills/ui-design-workflow/` | UI 设计全流程。做界面、出设计图、改版或审查时使用。内含下面 8 套规范，它们不是独立技能。 |

## 内含的上游规范

| 规范 | 入口（相对技能目录） | 来源 | 许可证 |
|---|---|---|---|
| product-design | `references/product-design/SKILL.md` | [mblode/agent-skills](https://github.com/mblode/agent-skills) | MIT，(c) 2026 Matthew Blode |
| frontend-design | `references/frontend-design/SKILL.md` | [anthropics/skills](https://github.com/anthropics/skills) | Apache-2.0，Anthropic, PBC |
| ui-ux-pro-max | `references/ui-ux-pro-max/SKILL.md` | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | MIT，(c) 2024 Next Level Builder |
| ui-design | `references/ui-design/SKILL.md` | [mblode/agent-skills](https://github.com/mblode/agent-skills) | MIT，(c) 2026 Matthew Blode |
| ui-animation | `references/ui-animation/SKILL.md` | [mblode/agent-skills](https://github.com/mblode/agent-skills) | MIT，(c) 2026 Matthew Blode |
| web-interface-guidelines | `references/web-interface-guidelines/SKILL.md` | [vercel-labs/web-interface-guidelines](https://github.com/vercel-labs/web-interface-guidelines) | MIT，(c) 2025 Vercel Labs |
| typography-audit | `references/typography-audit/SKILL.md` | [mblode/agent-skills](https://github.com/mblode/agent-skills) | MIT，(c) 2026 Matthew Blode |
| ui-verification | `references/ui-verification/SKILL.md` | [mblode/agent-skills](https://github.com/mblode/agent-skills) | MIT，(c) 2026 Matthew Blode |

## 目录

```
skills/ui-design-workflow/
├─ SKILL.md          唯一入口。DSH 只识别 skills 目录第一层的 SKILL.md
├─ NOTICE.md
├─ LICENSE           本技能原创文件的 MIT 许可
└─ references/
   ├─ product-design/
   ├─ frontend-design/
   ├─ ui-ux-pro-max/
   ├─ ui-design/
   ├─ ui-animation/
   ├─ web-interface-guidelines/
   ├─ typography-audit/
   └─ ui-verification/   每个文件夹：SKILL.md、LICENSE、UPSTREAM-FRONTMATTER.yaml，以及上游的 references / rules / scripts / data
scripts/
├─ install-windows.ps1
└─ install.sh
```

## 安装到 DSH / X6 Harness

DSH 和 X6 Harness 都会扫描：

| 系统 | 目录 |
|---|---|
| Windows | `%USERPROFILE%\.agents\skills\`（也就是 `C:\Users\<你的用户名>\.agents\skills\`） |
| macOS / Linux | `~/.agents/skills/` |

只认这一层里的 `SKILL.md`。装好后必须是 `.../.agents/skills/ui-design-workflow/SKILL.md`，不要多套一层文件夹。

安装脚本会先删掉上一版单独装进该目录的 8 个技能文件夹，只删这 8 个名字：`product-design`、`frontend-design`、`ui-ux-pro-max`、`ui-design`、`ui-animation`、`web-interface-guidelines`、`typography-audit`、`ui-verification`。不存在就跳过，其他文件夹不动。然后把 `skills/` 下每一个带 `SKILL.md` 的技能复制进去（目前就是 `ui-design-workflow`，已有同名目录会先删掉再覆盖）。

如果上一版装在了别的目录（例如 `%USERPROFILE%\.dsh\skills\` 或 `~/.dsh/skills/`），请手动删掉那里的 8 个旧文件夹，否则列表里还会看到它们。

### Windows 一行命令

在 PowerShell 里执行（会从 GitHub 下载 `main` 的仓库 zip，再安装）：

```powershell
irm https://raw.githubusercontent.com/saigonyangan-dev/skills/main/scripts/install-windows.ps1 | iex
```

### 从 git 克隆安装（Windows）

```powershell
git clone https://github.com/saigonyangan-dev/skills.git
cd skills
powershell -ExecutionPolicy Bypass -File .\scripts\install-windows.ps1
```

装到别的目录（8 个旧文件夹仍从 `%USERPROFILE%\.agents\skills` 删除）：

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install-windows.ps1 -Target D:\agent-skills
```

### 手动复制（Windows）

在仓库根目录打开 PowerShell：

```powershell
$s = "$env:USERPROFILE\.agents\skills"
$old = "product-design","frontend-design","ui-ux-pro-max","ui-design","ui-animation","web-interface-guidelines","typography-audit","ui-verification"
New-Item -ItemType Directory -Force $s | Out-Null
foreach ($n in $old) {
  $p = Join-Path $s $n
  if (Test-Path -LiteralPath $p -PathType Container) { Remove-Item -LiteralPath $p -Recurse -Force }
}
Get-ChildItem -LiteralPath .\skills -Directory | Where-Object { Test-Path (Join-Path $_.FullName "SKILL.md") } | ForEach-Object {
  $dest = Join-Path $s $_.Name
  if (Test-Path -LiteralPath $dest) { Remove-Item -LiteralPath $dest -Recurse -Force }
  Copy-Item -Recurse -LiteralPath $_.FullName -Destination $dest
}
```

### macOS / Linux

一行命令（下载 `main` 的仓库 zip 再安装）：

```bash
curl -fsSL https://raw.githubusercontent.com/saigonyangan-dev/skills/main/scripts/install.sh | bash
```

从克隆安装：

```bash
git clone https://github.com/saigonyangan-dev/skills.git
cd skills
bash scripts/install.sh
```

### 确认装好

DSH 会自动发现新技能，一般不用重启。新开一个对话，输入 `/` 应只看到一个 `ui-design-workflow`（不再有那 8 个）。也可以直接说「用 ui-design-workflow 设计一个设置页」。

## 用 `npx skills add` 安装

技能按 [skills.sh](https://skills.sh) 的目录约定放在 `skills/<name>/SKILL.md`。仓库根目录没有 `SKILL.md`，所以 CLI 会进入 `skills/`，找到 `ui-design-workflow` 后不再往下扫描 `references/`。

需要 Node.js 22.20 或更新版本。在项目目录执行：

```bash
npx skills add saigonyangan-dev/skills
```

只列出、不安装：

```bash
npx skills add saigonyangan-dev/skills --list
```

应只列出 `ui-design-workflow`。

## Claude Code 与 Codex 的路径

`npx skills` 按代理把技能装进不同目录（来源：[skills CLI 的代理表](https://github.com/vercel-labs/skills/blob/main/docs/agents.md)）。加上 `-g` 装到全局，不加则装进当前项目。

| 代理 | `--agent` | 项目目录 | 全局目录 |
|---|---|---|---|
| Claude Code | `claude-code` | `.claude/skills/` | `~/.claude/skills/` |
| Codex | `codex` | `.agents/skills/` | `~/.agents/skills/` |

```bash
npx skills add saigonyangan-dev/skills -a claude-code -g
npx skills add saigonyangan-dev/skills -a codex -g
```

Codex 的全局目录和 DSH / X6 Harness 相同，都是 `~/.agents/skills/`。Claude Code 不读这个目录，要用上面的 `-a claude-code`，或把 `skills/ui-design-workflow` 复制到 `~/.claude/skills/ui-design-workflow`。

DSH 不走 skills CLI，用上面的安装脚本。

## 依赖

- `ui-ux-pro-max` 的搜索脚本需要 **Python 3**（只用标准库，不用 pip）。Windows 上命令是 `python`、`python3` 或 `py -3` 之一。没装的话从 https://www.python.org/downloads/windows/ 安装并勾选「Add python.exe to PATH」。
- `ui-verification` 需要能打开目标页面的浏览器自动化（示例用 Playwright 的 page API）。
- `ui-animation/scripts` 里的录屏分析脚本可选：`extract_frames.py` 需要 ffmpeg，`track_motion.py` 需要 `opencv-python numpy`，`fit_curves.py` 需要 `numpy scipy`。

## 许可证

本仓库原创文件（`ui-design-workflow` 的编排说明、`scripts/`、本 README）使用 MIT，版权 (c) 2026 saigonyangan-dev，见 [LICENSE](LICENSE)。`references/` 里的第三方内容各自保留原许可证，见 [NOTICE.md](NOTICE.md)。

## 致谢

| 内容 | 上游 | 许可证 | 版权 |
|---|---|---|---|
| frontend-design | https://github.com/anthropics/skills | Apache-2.0 | Anthropic, PBC |
| ui-ux-pro-max | https://github.com/nextlevelbuilder/ui-ux-pro-max-skill | MIT | (c) 2024 Next Level Builder |
| web-interface-guidelines | https://github.com/vercel-labs/web-interface-guidelines | MIT | (c) 2025 Vercel Labs |
| product-design、ui-design、typography-audit、ui-verification、ui-animation | https://github.com/mblode/agent-skills | MIT | (c) 2026 Matthew Blode |
| ui-design-workflow 编排 | 本仓库 | MIT | (c) 2026 saigonyangan-dev |

上游规范偶尔会提到本包没带的技能（如 `app-verification`、`ax-audit`、`ghostwriter`、`planning`、`seo`、`tidy`），agent 会跳过对应检查。`web-interface-guidelines` 上游是斜杠命令，正文前加了一段「DSH 不替换 `$ARGUMENTS`」的适配说明，规则原文没改。

---

# English

Agent skills for DeepSeek Harness (DSH), X6 Harness (the DSH desktop build), Claude Code, and Codex.

After installation, DSH lists one skill: `ui-design-workflow`. Eight upstream design skills live in its `references/` directory and are read as steps. They are not separate skills.

## What this repository is

`ui-design-workflow` is an end-to-end UI design workflow. Use it when designing, redesigning, building, or reviewing a UI. It reads the bundled references in this order:

1. `product-design` — what each screen must help the user do, which states exist, and how a mistake is undone
2. `frontend-design` — aesthetic direction, avoiding a templated "AI" look
3. `ui-ux-pro-max` — search script for style, palette, and type (includes a Windows Chinese font note; Microsoft YaHei UI first)
4. Build or mock up with `ui-design` Build mode; read `ui-animation` only when motion is needed
5. Audit with `web-interface-guidelines`, then `typography-audit`, then `ui-design` Audit mode
6. Verify with `ui-verification`: screenshots and browser probes (Chinese and English, at 100% / 125% / 150% scale)

Each upstream `SKILL.md` has had its opening frontmatter removed (the original block is in `UPSTREAM-FRONTMATTER.yaml` beside it). The body is unchanged, so a recursive scanner does not register those files as separate skills.

## Skill list

| Skill | Path | What it does |
|---|---|---|
| `ui-design-workflow` | `skills/ui-design-workflow/` | End-to-end UI design. Use when designing, mocking, redesigning, or reviewing a UI. The eight references below are not separate skills. |

## Bundled upstream references

| Reference | Entry (relative to the skill) | Source | License |
|---|---|---|---|
| product-design | `references/product-design/SKILL.md` | [mblode/agent-skills](https://github.com/mblode/agent-skills) | MIT, (c) 2026 Matthew Blode |
| frontend-design | `references/frontend-design/SKILL.md` | [anthropics/skills](https://github.com/anthropics/skills) | Apache-2.0, Anthropic, PBC |
| ui-ux-pro-max | `references/ui-ux-pro-max/SKILL.md` | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | MIT, (c) 2024 Next Level Builder |
| ui-design | `references/ui-design/SKILL.md` | [mblode/agent-skills](https://github.com/mblode/agent-skills) | MIT, (c) 2026 Matthew Blode |
| ui-animation | `references/ui-animation/SKILL.md` | [mblode/agent-skills](https://github.com/mblode/agent-skills) | MIT, (c) 2026 Matthew Blode |
| web-interface-guidelines | `references/web-interface-guidelines/SKILL.md` | [vercel-labs/web-interface-guidelines](https://github.com/vercel-labs/web-interface-guidelines) | MIT, (c) 2025 Vercel Labs |
| typography-audit | `references/typography-audit/SKILL.md` | [mblode/agent-skills](https://github.com/mblode/agent-skills) | MIT, (c) 2026 Matthew Blode |
| ui-verification | `references/ui-verification/SKILL.md` | [mblode/agent-skills](https://github.com/mblode/agent-skills) | MIT, (c) 2026 Matthew Blode |

## Layout

```
skills/ui-design-workflow/
├─ SKILL.md          the only entry point; DSH reads SKILL.md one level under the skills directory
├─ NOTICE.md
├─ LICENSE           MIT for original files in this skill
└─ references/
   ├─ product-design/
   ├─ frontend-design/
   ├─ ui-ux-pro-max/
   ├─ ui-design/
   ├─ ui-animation/
   ├─ web-interface-guidelines/
   ├─ typography-audit/
   └─ ui-verification/   each folder: SKILL.md, LICENSE, UPSTREAM-FRONTMATTER.yaml, plus upstream references / rules / scripts / data
scripts/
├─ install-windows.ps1
└─ install.sh
```

## Install for DSH / X6 Harness

DSH and X6 Harness both scan:

| System | Directory |
|---|---|
| Windows | `%USERPROFILE%\.agents\skills\` (`C:\Users\<you>\.agents\skills\`) |
| macOS / Linux | `~/.agents/skills/` |

They only read `SKILL.md` in that first level. The installed file must be `.../.agents/skills/ui-design-workflow/SKILL.md`, with no extra directory in between.

The install script first deletes eight skill folders that an earlier pack installed separately, and only these exact names: `product-design`, `frontend-design`, `ui-ux-pro-max`, `ui-design`, `ui-animation`, `web-interface-guidelines`, `typography-audit`, `ui-verification`. Missing names are skipped. Every other folder is left alone. It then copies each directory under `skills/` that contains `SKILL.md` (today, `ui-design-workflow`). An existing copy of that skill is replaced.

If an older copy was installed somewhere else (for example `%USERPROFILE%\.dsh\skills\` or `~/.dsh/skills/`), delete those eight folders there yourself or they will still show up in the list.

### Windows one-liner

Run in PowerShell. This downloads the `main` branch zip from GitHub and installs it:

```powershell
irm https://raw.githubusercontent.com/saigonyangan-dev/skills/main/scripts/install-windows.ps1 | iex
```

### Install from a git clone (Windows)

```powershell
git clone https://github.com/saigonyangan-dev/skills.git
cd skills
powershell -ExecutionPolicy Bypass -File .\scripts\install-windows.ps1
```

Install elsewhere (the eight old folders are still removed from `%USERPROFILE%\.agents\skills`):

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install-windows.ps1 -Target D:\agent-skills
```

### Manual copy (Windows)

From the repository root in PowerShell:

```powershell
$s = "$env:USERPROFILE\.agents\skills"
$old = "product-design","frontend-design","ui-ux-pro-max","ui-design","ui-animation","web-interface-guidelines","typography-audit","ui-verification"
New-Item -ItemType Directory -Force $s | Out-Null
foreach ($n in $old) {
  $p = Join-Path $s $n
  if (Test-Path -LiteralPath $p -PathType Container) { Remove-Item -LiteralPath $p -Recurse -Force }
}
Get-ChildItem -LiteralPath .\skills -Directory | Where-Object { Test-Path (Join-Path $_.FullName "SKILL.md") } | ForEach-Object {
  $dest = Join-Path $s $_.Name
  if (Test-Path -LiteralPath $dest) { Remove-Item -LiteralPath $dest -Recurse -Force }
  Copy-Item -Recurse -LiteralPath $_.FullName -Destination $dest
}
```

### macOS / Linux

One-liner (downloads the `main` branch zip, then installs):

```bash
curl -fsSL https://raw.githubusercontent.com/saigonyangan-dev/skills/main/scripts/install.sh | bash
```

From a clone:

```bash
git clone https://github.com/saigonyangan-dev/skills.git
cd skills
bash scripts/install.sh
```

### Check the install

DSH picks up new skills on its own; a restart is usually unnecessary. Start a new conversation and type `/`. You should see only `ui-design-workflow`, not the eight references. You can also say "use ui-design-workflow to design a settings page".

## Install with `npx skills add`

Skills follow the [skills.sh](https://skills.sh) layout: `skills/<name>/SKILL.md`. There is no `SKILL.md` at the repository root, so the CLI enters `skills/`, finds `ui-design-workflow`, and does not walk into `references/`.

Requires Node.js 22.20 or newer. From a project directory:

```bash
npx skills add saigonyangan-dev/skills
```

List without installing:

```bash
npx skills add saigonyangan-dev/skills --list
```

That list should contain `ui-design-workflow` only.

## Claude Code and Codex paths

`npx skills` installs into a different directory per agent (source: [the skills CLI agent table](https://github.com/vercel-labs/skills/blob/main/docs/agents.md)). `-g` installs for your user; without it, skills land in the current project.

| Agent | `--agent` | Project path | Global path |
|---|---|---|---|
| Claude Code | `claude-code` | `.claude/skills/` | `~/.claude/skills/` |
| Codex | `codex` | `.agents/skills/` | `~/.agents/skills/` |

```bash
npx skills add saigonyangan-dev/skills -a claude-code -g
npx skills add saigonyangan-dev/skills -a codex -g
```

Codex's global directory is the same one DSH and X6 Harness scan: `~/.agents/skills/`. Claude Code does not read that directory. Use `-a claude-code`, or copy `skills/ui-design-workflow` to `~/.claude/skills/ui-design-workflow`.

DSH does not use the skills CLI. Use the install script above.

## Dependencies

- The `ui-ux-pro-max` search script needs **Python 3** (standard library only, no pip). On Windows the command is one of `python`, `python3`, or `py -3`. If it is missing, install it from https://www.python.org/downloads/windows/ and check "Add python.exe to PATH".
- `ui-verification` needs browser automation that can open the page under test (the examples use the Playwright page API).
- Screen-recording analysis under `ui-animation/scripts` is optional: `extract_frames.py` needs ffmpeg, `track_motion.py` needs `opencv-python numpy`, and `fit_curves.py` needs `numpy scipy`.

## License

Original files in this repository (the `ui-design-workflow` orchestrator, `scripts/`, and this README) are MIT, copyright (c) 2026 saigonyangan-dev. See [LICENSE](LICENSE). Third-party files under `references/` keep their own licenses. See [NOTICE.md](NOTICE.md).

## Credits

| Material | Upstream | License | Copyright |
|---|---|---|---|
| frontend-design | https://github.com/anthropics/skills | Apache-2.0 | Anthropic, PBC |
| ui-ux-pro-max | https://github.com/nextlevelbuilder/ui-ux-pro-max-skill | MIT | (c) 2024 Next Level Builder |
| web-interface-guidelines | https://github.com/vercel-labs/web-interface-guidelines | MIT | (c) 2025 Vercel Labs |
| product-design, ui-design, typography-audit, ui-verification, ui-animation | https://github.com/mblode/agent-skills | MIT | (c) 2026 Matthew Blode |
| ui-design-workflow orchestrator | this repository | MIT | (c) 2026 saigonyangan-dev |

Upstream text sometimes names skills this bundle does not include (`app-verification`, `ax-audit`, `ghostwriter`, `planning`, `seo`, `tidy`). The agent skips that check and says so. `web-interface-guidelines` upstream is a slash command; one clearly marked note was prepended ("DSH does not substitute `$ARGUMENTS`"). The rule text is unchanged.
