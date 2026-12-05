---
name: ui-design-workflow
description: "UI 设计全流程（打包版，内含 8 套设计规范）：做界面、出设计图、改版或审查 UI 时使用，按顺序读 product-design、frontend-design、ui-ux-pro-max、web-interface-guidelines、typography-audit、ui-design、ui-verification。Bundled end-to-end UI design workflow: use when designing, redesigning, building or reviewing any UI (web, desktop/WebView, tray, mockups); product decisions -> taste -> style/palette/font lookup -> build -> audits -> screenshot verification."
whenToUse: "新界面、改版、设计稿/mockup、托盘或桌面窗口、中英双语界面、上线前 UI 审查。New screens, redesigns, mockups, desktop/tray windows, bilingual (zh/en) UI, pre-ship UI review."
metadata:
  pack: "dsh-ui-design-skill-bundle"
  license: "MIT (this file); bundled references keep their own licenses, see references/<name>/LICENSE*"
---

# UI Design Workflow / UI 设计全流程（打包版）

This one skill bundles eight upstream design skills as **references**. They are not separate skills: when a stage below says *read*, open that file with your file-reading tool, using the path relative to this skill's directory, and follow it as written.

本技能把 8 套上游设计规范打包在 `references/` 下，它们不是独立技能。到某一步时，用读文件工具按下面的相对路径（相对本技能目录）打开对应文件并照做。某一步不适用就写一句理由，不要悄悄跳过。

## How to read the references / 读取规则

- Each reference lives in `references/<name>/` and its entry file is `references/<name>/SKILL.md` (upstream text, frontmatter moved to `UPSTREAM-FRONTMATTER.yaml`).
- **Relative paths inside a reference resolve from that reference's own folder.** Example: in `references/ui-design/SKILL.md`, `rules/a11y-icon-controls-labeled.md` means `references/ui-design/rules/a11y-icon-controls-labeled.md`.
- When a reference says "load / use / hand off to the `<name>` skill", open `references/<name>/SKILL.md`; when it names a file inside another skill, prefix that skill's folder. Examples: "`ui-design` Audit mode" → `references/ui-design/SKILL.md`, section Audit mode; "`ui-design`'s ship-readiness file" → `references/ui-design/references/ship-readiness.md`; "`ui-verification`'s rule coverage" → `references/ui-verification/references/rule-coverage.md`.
- Skills that a reference mentions but this bundle does not include (`app-verification`, `ax-audit`, `ghostwriter`, `planning`, `seo`, `tidy`, `codebase-architecture`): skip that check and say so.
- Read only what the current stage needs; the rule folders are large. 只读当前步骤需要的文件。

| Name | Entry file 入口 | What it is |
|---|---|---|
| product-design | `references/product-design/SKILL.md` | Flows, states, scope, reversibility |
| frontend-design | `references/frontend-design/SKILL.md` | Aesthetic direction, anti-template taste |
| ui-ux-pro-max | `references/ui-ux-pro-max/SKILL.md` | Style / palette / font / UX database + `scripts/search.py` |
| ui-design | `references/ui-design/SKILL.md` | Direction, Build, Audit, Break modes |
| ui-animation | `references/ui-animation/SKILL.md` | Motion (only when needed) |
| web-interface-guidelines | `references/web-interface-guidelines/SKILL.md` | Vercel interface rules checklist |
| typography-audit | `references/typography-audit/SKILL.md` | 78 typography rules |
| ui-verification | `references/ui-verification/SKILL.md` | Browser probes, screenshots, exploratory pass |

## Stages / 步骤

| # | Stage 阶段 | Read 读取 | Hand-off 交接物 |
|---|---|---|---|
| 1 | Product decisions 先想清楚要让用户完成什么 | `references/product-design/SKILL.md` | Per screen: job-to-be-done, primary action, states (empty / loading / error / success / disabled / offline), destructive actions + recovery |
| 2 | Taste direction 定审美方向 | `references/frontend-design/SKILL.md` (+ `references/ui-design/SKILL.md` → **Direction mode** when a design system must be defined or extracted) | One-paragraph direction: tone, palette idea, type idea, density, what to avoid |
| 3 | Lookup 查资料定规范 | `references/ui-ux-pro-max/SKILL.md`, then run its search script (below) | Design spec: style, colour tokens (with contrast), font stack, spacing scale, radius, icon set, motion rules |
| 4 | Build / mockup 实现或出设计图 | `references/ui-design/SKILL.md` → **Build mode**; `references/ui-animation/SKILL.md` only if motion is needed | Real-content screens / code, both languages |
| 5 | Audit 审查 | `references/web-interface-guidelines/SKILL.md` → `references/typography-audit/SKILL.md` → `references/ui-design/SKILL.md` **Audit mode** (and **Break mode** for worst-case data) | Findings `file:line – rule – fix`; fix, then re-audit |
| 6 | Verify 截图验收 | `references/ui-verification/SKILL.md` | Before/after screenshots + probe evidence; exploratory pass as a real user |

### Stage 3: running the ui-ux-pro-max search / 第 3 步：运行搜索脚本

The script lives at `references/ui-ux-pro-max/scripts/search.py` inside this skill. Its upstream text says "run from the directory containing this SKILL.md" — that directory is `references/ui-ux-pro-max/`. Either `cd` there and run `python scripts/search.py …`, or call it by its absolute path from anywhere (keep your shell in the project):

```bash
# <skill-dir> = this skill's directory, e.g. %USERPROFILE%\.agents\skills\ui-design-workflow
python "<skill-dir>/references/ui-ux-pro-max/scripts/search.py" "<product> <industry> <keywords>" --design-system -p "<Project>"
python "<skill-dir>/references/ui-ux-pro-max/scripts/search.py" "<keywords>" --domain style        # also: color, typography, ux, icons, chart, landing, product
python "<skill-dir>/references/ui-ux-pro-max/scripts/search.py" "chinese" --domain typography      # CJK pairings (Noto Sans SC / TC)
python "<skill-dir>/references/ui-ux-pro-max/scripts/search.py" "<keywords>" --stack html-tailwind  # or react, wpf, winui, ...
```

Use `python`, else `python3`, else `py -3` (Windows). Python 3 standard library only — no pip install. With `--persist` / `--output-dir`, pass the project's absolute path so nothing is written inside the skill.

### Chinese / Windows font stack / 中文与 Windows 字体（pack note）

The ui-ux-pro-max data recommends Google-hosted Noto Sans SC/TC for Chinese. For Windows desktop apps, WebView2 windows and tray UIs, and for users in mainland China (Google Fonts may be slow or blocked), prefer **system fonts first**, no web-font download:

```css
font-family: "Segoe UI Variable Text", "Segoe UI", "Microsoft YaHei UI", "Microsoft YaHei",
             "PingFang SC", "Hiragino Sans GB", "Noto Sans SC", "Noto Sans CJK SC", system-ui, sans-serif;
/* numbers / balances: add font-variant-numeric: tabular-nums; */
```

- 微软雅黑 UI (Microsoft YaHei UI) is the Windows UI variant with tighter line metrics — use it for controls and compact UI; Microsoft YaHei for long text.
- Do not set Chinese text in synthetic bold/italic; use weights 400 / 600 (YaHei ships Regular, Bold, Light).
- Chinese body text: line-height 1.6–1.75; no letter-spacing on CJK; never `text-transform: uppercase` on mixed zh/en labels.

### Bilingual checks / 中英双语检查

- Build every screen in both languages; English is usually 30–60% longer — check wrapping, truncation and overflow in English first.
- Labels and buttons: `white-space: nowrap` + a minimum width, or rewrite the copy; never let a 2-character button wrap one character per line.
- Desktop/WebView: screenshot at Windows scale 100%, 125%, 150% (device scale factor 1, 1.25, 1.5); no horizontal scrollbar at any scale.

## Output at the end / 最终交付

1. Spec (stage 1–3 hand-offs) 设计规范
2. Screens or code 设计图或代码
3. Audit findings + what was fixed 审查结果及修复
4. Verification screenshots (zh + en, each scale) 验收截图
