# Engineering Agents

A reusable role and workflow framework for a human-supervised engineering AI team powered by Pi and Herdr.

## Goals

- Give the user one entry point: **Engineering Lead**.
- Delegate focused work to specialist agents with explicit responsibilities and handoff contracts.
- Reuse role definitions and workflow documentation across independent environments.
- Keep machine-specific configuration, credentials, and company-private knowledge outside this repository.
- Require human approval for consequential actions, especially Jira worklog writes, production changes, releases, and business decisions.

## Architecture

```text
User
  |
  v
Engineering Lead
  |-- Daily Worklog
  |-- Brand Regression
  |-- Brand Investigator
  |-- Brand Test Runner
  '-- Knowledge Curator

Shared Git repository:
  roles/ + workflows/ + templates/ + config examples

Each machine (independent):
  Herdr runtime + Pi runtime + local MCP connections
  local project allowlist + local secrets + private engineering knowledge
```

This repository defines **what each role is responsible for and how it should work**. It does not itself register persistent agents in Herdr, start Pi processes, grant tool permissions, or provide MCP credentials. Those are configured independently on each machine.

## Roles

| Role | Responsibility |
|---|---|
| [Engineering Lead](roles/engineering-lead/ROLE.md) | Intake, planning, delegation, coordination, final report |
| [Daily Worklog](roles/daily-worklog/ROLE.md) | Git activity analysis and Jira worklog draft/reconciliation |
| [Brand Regression](roles/brand-regression/ROLE.md) | Regression planning and execution based on brand rules and code changes |
| [Brand Investigator](roles/brand-investigator/ROLE.md) | Evidence-based investigation of brand/order integration issues |
| [Brand Test Runner](roles/brand-test-runner/ROLE.md) | Test data preparation, test execution, and evidence collection |
| [Knowledge Curator](roles/knowledge-curator/ROLE.md) | Curate verified, reusable engineering knowledge |

## Operating principles

1. **Lead is the only default user-facing coordinator.** Specialists report to Lead; they do not independently expand scope.
2. **One task, one accountable owner.** Lead may ask multiple specialists for independent evidence, but assigns one owner for each deliverable.
3. **Evidence before conclusions.** Distinguish observed facts, inferences, assumptions, and unknowns.
4. **Environment boundaries are strict.** bi-dev and VPS are separate execution environments. Never assume shared files, processes, MCP connections, credentials, models, or Herdr panes.
5. **Least privilege.** A role prompt is not a security boundary. Enforce tool and credential permissions in the runtime/MCP configuration.
6. **Human approval for consequential writes.** Never perform production changes, formal releases, Jira worklog writes, destructive operations, or business decisions without explicit approval.
7. **No secrets in Git.** Never commit tokens, passwords, private keys, connection strings, customer data, or internal company records.
8. **Knowledge must be verified.** Do not turn a one-off hypothesis into a general rule.

## Repository layout

- `roles/`: role contracts and prompt guidance.
- `workflows/`: repeatable task procedures and approval gates.
- `templates/`: reusable report formats.
- `configs/`: safe examples only; actual host-specific config stays local.

## Deployment model

Clone this repository independently on each machine. Each machine maintains its own local runtime configuration and enabled roles. Start with Engineering Lead and only the specialist roles needed for the task.

Suggested local layout (adapt to the machine; this is not enforced):

```text
engineering-agents/
  roles/
  workflows/
  templates/
  configs/                 # tracked examples only
  local/                   # ignored, machine-specific
  reports/                 # ignored, generated reports
```

See [deployment guide](workflows/deployment.md) and [bi-dev example](configs/bi-dev.example.yaml).

## Safety and approval

- Read-only inspection may proceed within the configured repository and tool allowlist.
- Jira worklog creation requires a complete draft and explicit user confirmation.
- Production database writes, production file operations, releases, and destructive changes require explicit approval at the point of action.
- If an operation cannot be verified after execution, report it as unverified rather than successful.

## Status

Initial framework. Implement and validate the Lead + Daily Worklog path first. Add or enable other specialists incrementally.


## Pi role launcher

A small launcher is provided at [bin/pi-agent](bin/pi-agent). Install it as a user command from the repository root:

```bash
make pi-agent
```

This creates or refreshes the symlink `~/.local/bin/pi-agent`. If `~/.local/bin` is already in `PATH`, you can immediately run the command from any directory:

```bash
pi-agent
pi-agent lead
pi-agent investigator
pi-agent regression
pi-agent worklog
pi-agent test
pi-agent curator
pi-agent normal
```

With no role argument, it displays an interactive role menu. Additional arguments are passed to Pi, so an existing session can be resumed, for example:

```bash
pi-agent lead --session <session-id>
```

If `~/.local/bin` is not in `PATH`, the Make target prints the one-line command needed to enable it in the current shell. It deliberately does not edit `.bashrc`, `.profile`, or other shell startup files. The launcher resolves the repository through its symlink, so the repository does not need to be located at a hard-coded path. You can override the location with `ENGINEERING_AGENTS_DIR` if needed.

Remove the installed command with:

```bash
make uninstall-pi-agent
```

The launcher does not modify the original `pi` command, create Herdr agents, or grant additional MCP permissions.


## Magpie Subagents

Magpie-importable agent definitions live in `subagents/`. Each Markdown file begins with YAML front matter containing both required fields:

```yaml
---
name: brand-regression
description: 根据品牌方案和代码改动执行品牌回归并输出证据。
---
```

Import the files from the `subagents/` directory in Magpie. Start with `engineering-lead.md`, then import the specialist agents you need. Keep the filename and front-matter `name` aligned. After updating a file in GitHub, refresh/re-import that Subagent in Magpie if it does not auto-sync.

A **Role** defines responsibilities and boundaries; a **Subagent** is the independently invokable agent prompt that implements a role. Skills provide reusable capabilities/knowledge; workflows define the sequence and handoffs between agents. A Markdown prompt does not itself grant tools, MCP permissions, credentials, or start a runtime process.

### Available Subagents

| File | Responsibility |
|---|---|
| [engineering-lead](subagents/engineering-lead.md) | Intake, delegation and delivery coordination |
| [brand-regression](subagents/brand-regression.md) | Brand scenario regression |
| [brand-investigator](subagents/brand-investigator.md) | Evidence-based brand/order investigation |
| [brand-test-runner](subagents/brand-test-runner.md) | Test data and test execution |
| [backend-developer](subagents/backend-developer.md) | Backend implementation |
| [frontend-developer](subagents/frontend-developer.md) | H5/Web implementation |
| [api-tester](subagents/api-tester.md) | API contract and response testing |
| [apifox-manager](subagents/apifox-manager.md) | Apifox documentation and CLI synchronization |
| [code-reviewer](subagents/code-reviewer.md) | Independent code review |
| [daily-worklog](subagents/daily-worklog.md) | Evidence-based Jira worklog draft |
| [knowledge-curator](subagents/knowledge-curator.md) | Verified engineering knowledge curation |

The repository contains reusable prompts only. Keep company-private business rules, credentials, environment URLs, and customer data in private local knowledge/configuration—not in this public repository.
