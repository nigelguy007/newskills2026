# newskills2026

A remade set of agent skills for Claude Code.

- **3,690 skills** in `skills/<slug>/`, one directory per skill, each with a `SKILL.md`.
- Each remade `SKILL.md` has normalised frontmatter, an improved `description` with trigger phrases,
  a "When to use" section (added where the upstream skill had none), and a JulieMango copyright footer.
- Supporting files (scripts, references, assets) are copied unchanged from the upstream skill.
- `MANIFEST.json` lists every skill with its source repository, commit, licence, and review flags.
- `ATTRIBUTIONS.md` lists the 61 upstream repositories and their licences.
- `LICENSES/` holds the original licence text for each upstream repository.

## Copyright and licensing

The JulieMango copyright covers the remade material in each skill (frontmatter, description, "When to use",
footer). The underlying skill content is © its original authors and is used under its original licence:
**MIT** (3,368 skills) or **Apache-2.0** (322 skills). Original licence texts are in `LICENSES/` and the original
notices are retained, as those licences require. See `ATTRIBUTIONS.md` for the source of each skill.

## Install globally

```bash
git clone https://github.com/nigelguy007/newskills2026
cd newskills2026
./install.sh          # installs into ~/.claude/skills
```

Existing skills with the same name that were not installed by this script are moved to
`~/.claude/newskills-backup/<timestamp>/` first.

## Review flags

`MANIFEST.json` carries `review_flags` from an automated first-120-lines review:

- `needs-paid-service`: the skill depends on a paid or proprietary API, subscription, or account.
- `unclear-scope`: the source is a test fixture or stub with no real instructions.
- `frontmatter-broken`: a stray `---` block remains in the body.
- `contains-credential-like-string`: a literal that looks credential-like; reviewed and found to be a public key
  or a placeholder.

These flags are advisory. They were set on the first 120 lines of each file only.

## Known limitations

- Skill bodies are the upstream text. Only the frontmatter, description, and "When to use" section were rewritten.
- Roughly 1,150 relative links in upstream skills point at files outside the skill folder. They are left unchanged.
- Upstream sample credentials (for example AWS's `AKIAIOSFODNN7EXAMPLE`) appear in documentation examples. They are not real credentials.
