# NOTICE

This repository (https://github.com/saigonyangan-dev/skills) is a collection of agent skills. The skill `skills/ui-design-workflow` bundles eight third-party skills as reference folders under `skills/ui-design-workflow/references/<name>/`. Each reference folder keeps its upstream license file. Upstream text is unchanged except as listed under "Modifications".

Original files in this repository — the ui-design-workflow orchestrator (`skills/ui-design-workflow/SKILL.md`), `scripts/`, `README.md`, and `LICENSE` — are MIT, copyright (c) 2026 saigonyangan-dev. Third-party content keeps the license in its own folder.

| Folder (under skills/ui-design-workflow/references/) | Upstream | Path | Commit | License | Copyright | License file in repo |
|---|---|---|---|---|---|---|
| frontend-design | https://github.com/anthropics/skills | skills/frontend-design | c82f95b | Apache License 2.0 | Anthropic, PBC | skills/ui-design-workflow/references/frontend-design/LICENSE.txt |
| ui-ux-pro-max | https://github.com/nextlevelbuilder/ui-ux-pro-max-skill | .claude/skills/ui-ux-pro-max (data, scripts, references) | 81926e8 | MIT | (c) 2024 Next Level Builder | skills/ui-design-workflow/references/ui-ux-pro-max/LICENSE |
| web-interface-guidelines | https://github.com/vercel-labs/web-interface-guidelines | command.md, README.md, AGENTS.md | 434b7f9 | MIT | (c) 2025 Vercel Labs | skills/ui-design-workflow/references/web-interface-guidelines/LICENSE |
| product-design | https://github.com/mblode/agent-skills | skills/product-design | 5baae5b | MIT | (c) 2026 Matthew Blode | skills/ui-design-workflow/references/product-design/LICENSE.md |
| ui-design | https://github.com/mblode/agent-skills | skills/ui-design | 5baae5b | MIT | (c) 2026 Matthew Blode | skills/ui-design-workflow/references/ui-design/LICENSE.md |
| typography-audit | https://github.com/mblode/agent-skills | skills/typography-audit | 5baae5b | MIT | (c) 2026 Matthew Blode | skills/ui-design-workflow/references/typography-audit/LICENSE.md |
| ui-verification | https://github.com/mblode/agent-skills | skills/ui-verification | 5baae5b | MIT | (c) 2026 Matthew Blode | skills/ui-design-workflow/references/ui-verification/LICENSE.md |
| ui-animation | https://github.com/mblode/agent-skills | skills/ui-animation | 5baae5b | MIT | (c) 2026 Matthew Blode | skills/ui-design-workflow/references/ui-animation/LICENSE.md |
| (skill root) ui-design-workflow/SKILL.md | written for this repository | — | — | MIT | (c) 2026 saigonyangan-dev | skills/ui-design-workflow/LICENSE |

## Modifications (Apache-2.0 §4(b) / MIT notice)

- All bundled skills were moved from `<name>/` to `ui-design-workflow/references/<name>/`. The YAML frontmatter was removed from each `SKILL.md` so DSH does not register them as separate skills; the original frontmatter, plus a pack-added `metadata` mapping (upstream URL, path, commit, license), is kept verbatim in `UPSTREAM-FRONTMATTER.yaml` in the same folder. SKILL.md bodies and all other files are unchanged.
- frontend-design (Apache-2.0): moved, frontmatter moved to UPSTREAM-FRONTMATTER.yaml. Body and LICENSE.txt unchanged.
- web-interface-guidelines: upstream ships a slash command (`command.md`), not a skill. The pack added `name` and a longer `description` to its frontmatter (now in UPSTREAM-FRONTMATTER.yaml), prepended one clearly marked "DSH adapter note" paragraph (DSH does not substitute `$ARGUMENTS`), and copied `README.md` → `skills/ui-design-workflow/references/web-interface-guidelines/references/full-guidelines.md` and `AGENTS.md` → `skills/ui-design-workflow/references/web-interface-guidelines/references/agents-rules.md`. Rule text is unchanged. Published guidelines: https://vercel.com/design/guidelines
- ui-ux-pro-max: copied from the repository's self-contained `.claude/skills/ui-ux-pro-max` folder (identical data/scripts to `src/ui-ux-pro-max`); repository LICENSE added to the folder. Its `skills/ui-design-workflow/references/ui-ux-pro-max/data/google-font-licenses.json` lists the licenses of the Google Fonts it references; the pack bundles no font files.

## Not bundled

Companion skills referenced by the mblode skills (app-verification, ax-audit, ghostwriter, planning, seo, tidy, codebase-architecture) are MIT too but were not requested and are not included.

Third-party notices for other skills in anthropics/skills (e.g. imageio in THIRD_PARTY_NOTICES.md) do not apply: frontend-design contains no third-party code.
