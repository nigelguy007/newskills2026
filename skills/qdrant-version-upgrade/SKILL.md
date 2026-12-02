---
name: qdrant-version-upgrade
description: 'Explains Qdrant version compatibility and how to upgrade a running cluster: matching SDK and server minor versions, moving one minor version at a time, and rolling upgrades with replication factor 2 or higher. Use when the user asks ''can I upgrade Qdrant without downtime'', ''which SDK works with this server'', or ''how do I upgrade Qdrant safely''.'
license: MIT
---

## When to use

- Planning an upgrade of a self-hosted Qdrant server or cluster
- Checking whether an SDK version is compatible with the server
- Performing a rolling upgrade of a replicated cluster

# Qdrant Version Upgrade

Qdrant has the following guarantees about version compatibility:

- Major and minor versions of Qdrant and SDK are expected to match. For example, Qdrant 1.17.x is compatible with SDK 1.17.x.

- Qdrant is tested for backward compatibility between minor versions. For example, Qdrant 1.17.x should be compatible with SDK 1.16.x. Qdrant server 1.16.x is also expected to be compatible with SDK 1.17.x, but only for the subset of features that were available in 1.16.x.

- For migration to the next minor version, it is recommended to first upgrade the SDK to the next minor version and then upgrade the Qdrant server.

- Storage compatibility is only guaranteed for one minor version. For example, data stored with Qdrant 1.16.x is expected to be compatible with Qdrant 1.17.x. If you need to migrate more than one minor version, it is required do the upgrade step by step, one minor version at a time. For example, to migrate from 1.15.x to 1.17.x, you need to first upgrade to 1.16.x and then to 1.17.x. Note: Qdrant Cloud automates this process, so you can directly upgrade from 1.15.x to 1.17.x without intermediate steps.

- A Qdrant cluster with a replication factor of 2 or higher can be upgraded without downtime by performing a rolling upgrade. This means that you can upgrade one node at a time while the other nodes continue to serve requests. This allows you to maintain availability of your application during the upgrade process. More about replication factor: [Replication factor](https://search.qdrant.tech/md/documentation/operations/distributed_deployment/?s=replication-factor)

For managing Qdrant version upgrades in Qdrant Cloud, you can use the [qcloud](https://github.com/qdrant/qcloud-cli) CLI tool.

---

**Copyright © 2026 JulieMango.** This remade version (normalised frontmatter, improved description, "When to use" guidance) is © JulieMango. The underlying skill is © its original authors, from [github/awesome-copilot](https://github.com/github/awesome-copilot) (commit `3e66ff32306a`), licensed under **MIT**. The original licence text is in `LICENSES/github__awesome-copilot.txt`. Original notices are retained; see `ATTRIBUTIONS.md`.
