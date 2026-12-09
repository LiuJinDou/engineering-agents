# Deployment model: independent machine runtimes

## Principle

The repository is shared; runtime instances are not. bi-dev and VPS each have their own Pi installation, Herdr workspace, model/provider settings, MCP connections, local files, and credentials.

## Per-machine setup

1. Clone this repository on the target machine.
2. Verify Pi and Herdr versions and inspect their local help/configuration.
3. Configure local project allowlists and private knowledge paths.
4. Configure MCP connections and permissions independently.
5. Configure the Lead launcher to load `roles/engineering-lead/ROLE.md`.
6. Configure only the specialist roles needed on that host.
7. Verify each agent's actual tools and working directory before delegating.
8. Run a read-only smoke test before enabling any write workflow.

## Runtime distinction

- Role Markdown describes behavior and handoff contracts.
- Pi supplies model execution, system prompt loading, and tools.
- Herdr manages workspaces/panes/agent instances and interaction.
- MCP configuration supplies external system capabilities.
- None of these permissions are granted merely by adding a role file.

Use the exact CLI syntax supported by the installed versions. Do not assume a launcher flag exists without checking local help.

## Environment separation

- bi-dev config must point only to approved bi-dev repositories and connections.
- VPS config must point only to approved VPS repositories and connections.
- Never copy credentials, local config, or runtime state between hosts.
- A Lead running on one host must not claim to have inspected the other host unless a separately authorized remote mechanism was used.

## Initial rollout

1. Start with Lead + Daily Worklog on bi-dev.
2. Validate read-only Git/Jira analysis.
3. Validate draft generation and explicit confirmation gate.
4. Validate Jira write and read-after-write only after the user approves a test entry.
5. Add Brand Investigator, Test Runner, and Regression when their MCP and knowledge paths are verified.
