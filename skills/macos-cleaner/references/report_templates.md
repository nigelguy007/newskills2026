# Report Templates

Detailed report templates referenced from `SKILL.md`. The core report format and classification legend live in SKILL.md; this file holds the longer, fill-in-the-blank templates so they load only when needed.

## Docker Report: Required Object-Level Detail

Docker reports must list every individual object, not just categories:

```markdown
#### Dangling Images (no tag, no container references)
| Image ID | Size | Created | Safe? |
|----------|------|---------|-------|
| a02c40cc28df | 884 MB | 2 months ago | ✅ No container uses it |
| 555434521374 | 231 MB | 3 months ago | ✅ No container uses it |

#### Stopped Containers
| Name | Image | Status | Size |
|------|-------|--------|------|
| ragflow-mysql | mysql:8.0 | Exited 2 weeks ago | 1.2 GB |

#### Volumes
| Volume | Size | Mounted By | Contains |
|--------|------|------------|----------|
| ragflow_mysql_data | 1.8 GB | ragflow-mysql | MySQL databases |
| redis_data | 500 MB | (none - dangling) | Redis dump |

#### 🔴 Database Volumes Requiring Inspection
| Volume | Inspected Contents | User Decision |
|--------|--------------------|---------------|
| ragflow_mysql_data | 8 databases, 45 tables | Still need? |
```

## High-Quality Report Template (Chinese)

After multi-layer exploration, present findings using this proven template:

```markdown
## 📊 Deep Disk Space Analysis Report

**Analysis date**: YYYY-MM-DD
**Tools used**: Mole CLI + multi-level directory exploration
**Analysis principles**: Safety first; real value over vanity numbers

---

### Overview

| Area | Total usage | Key findings |
|------|-------------|--------------|
| **Home** | XXX GB | Library takes up half (XXX GB) |
| **App Library** | XXX GB | Overlaps with Home/Library in the count |
| **Applications** | XXX GB | The app bundles themselves |

---

### 🟢 Absolutely Safe to Delete (about X.X GB)

| Item | Size | Location | Impact of deletion | Cleanup command |
|------|------|----------|--------------------|-----------------|
| **Trash** | XXX MB | ~/.Trash | None - files you have already decided to delete | Empty the Trash |
| **npm _npx** | X.X GB | ~/.npm/_npx | Re-downloaded the next time you run an npx command | `rm -rf ~/.npm/_npx` |
| **Old Homebrew versions** | XX MB | /opt/homebrew | None - already replaced by newer versions | `brew cleanup --prune=0` |

**Trash contents preview**:
- [List the main files]

---

### 🟡 Items That Need Your Confirmation

#### 1. [Item name] (X.X GB) - [Status description]

| Subdirectory | Size | Last used |
|--------------|------|-----------|
| [Subdirectory 1] | X.X GB | >X months |
| [Subdirectory 2] | X.X GB | >X months |

**Question**: [The question the user needs to answer]

---

#### 2. Old files in Downloads (X.X GB)

| File/Directory | Size | Age | Recommendation |
|----------------|------|-----|----------------|
| [File 1] | X.X GB | - | [Recommendation] |
| [File 2] | XXX MB | >X months | [Recommendation] |

**Recommendation**: Check Downloads manually and delete files you no longer need.

---

#### 3. Volumes from Inactive Docker Projects

| Project prefix | Data it may contain | Needs your confirmation |
|----------------|---------------------|-------------------------|
| `project1_*` | MySQL, Redis | Still in use? |
| `project2_*` | Postgres | Still in use? |

**Note**: I will not use `docker volume prune -f`. I will only delete the volumes of specific projects after you confirm.

---

### 🔴 Not Recommended for Deletion (Valuable Caches)

| Item | Size | Why keep it |
|------|------|-------------|
| **Xcode DerivedData** | XX GB | Build cache for [project name]; after deletion the next build takes X minutes |
| **npm _cacache** | X.X GB | Every npm package you have downloaded; after deletion they must be downloaded again |
| **~/.cache/uv** | XX GB | Python package cache; re-downloading is slow on China network conditions |
| [Other valuable caches] | X.X GB | [Reason to keep] |

---

### 📋 Other Findings

| Item | Size | Notes |
|------|------|-------|
| **OrbStack/Docker** | XX GB | Normal VM/container usage |
| [Other findings] | X.X GB | [Notes] |

---

### ✅ Recommended Actions

**Can run immediately** (no confirmation needed):
```bash
# 1. Empty the Trash (XXX MB)
# Manual: Finder → Empty Trash

# 2. npm _npx (X.X GB)
rm -rf ~/.npm/_npx

# 3. Old Homebrew versions (XX MB)
brew cleanup --prune=0
```

**Estimated space freed**: ~X.X GB

---

**To run after your confirmation**:

1. **[Item 1]** - [Confirmation question]
2. **[Item 2]** - [Confirmation question]
3. **Docker projects** - Tell me which projects you are sure you no longer use
```

Skipped: nothing; the heading "High-Quality Report Template (Chinese)" is kept as is, since it names the template's language, not this file's.
