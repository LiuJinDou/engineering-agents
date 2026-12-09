# Workflow: Daily Worklog

## Trigger and target

- Trigger manually when the user asks, for example: "记录一下今天工时".
- Scope: bi-dev only; never scan VPS.
- Standard daily total: **8h / 480 minutes**.
- Prepare a draft first. Jira writes require explicit approval.

## 1. Preconditions

- Verify host identity is bi-dev.
- Load local repository allowlist, Git identities, timezone, Jira connection, brand-support mappings, and Sprint Daily Support issue key.
- Confirm Pi session history and Herdr activity can be inspected using the installed versions' supported commands/APIs.
- If a required mapping is absent, continue collecting evidence but mark affected work unresolved.

## 2. Reconstruct today's work

Build a chronological work timeline from:
- Pi sessions for the requested date: user prompts, agent actions, project context, task topics, issue keys, order/document numbers, brand names, and active intervals where they can be reliably determined.
- Herdr pane/agent activity: identify which agent/session/project was active. Pane lifetime alone is not work duration.
- Git: branch, commit, author, timestamp, hash, subject, changed paths, and relevant diff context.
- Jira: issues referenced by sessions/branches/commits and existing worklogs.
- User-provided non-code activities: incident triage, order investigation, meetings, reviews, communication, and support.

Do not assume an entire Pi session's elapsed time was active work. Remove idle gaps and duplicate/overlapping time. Git timestamps corroborate activity but never define duration.

## 3. Resolve each work item to Jira

Apply this priority:

1. Direct Jira key in branch, commit, session, or user context; verify issue scope.
2. If code exists but no key, inspect code changes and session context, search Jira by feature/module/defect wording, and verify the matching issue.
3. If there is no code/direct key but an exception/order investigation identifies a brand, look up that brand's configured support issue; if absent, search Jira and verify the correct brand-support issue.
4. If it is daily support and no brand can be identified, use the configured Sprint Daily Support issue only after verifying it is the intended active issue/Sprint.
5. If no reliable mapping is found, mark unresolved and ask the user. Do not discard the work or assign it to an unrelated issue.

Never invent an issue key. Do not assume a brand-support issue or Sprint Daily Support issue from a title alone.

## 4. Allocate time and reconcile to 8h

- Daily target is exactly 480 minutes.
- Allocate only evidence-backed work intervals or user-confirmed durations.
- Do not calculate duration from commit count, diff size, or first-to-last commit time.
- Do not double-count concurrent/overlapping work.
- Do not auto-round.
- If supported time is below 8h, show the shortfall and ask what work/time is missing.
- If supported time exceeds 8h, show the excess and ask how to handle it.
- Never fabricate an entry just to force the sum to 8h.
- The final approved allocation must total 8h before submission.

## 5. Draft

For each proposed worklog show:
- Issue key/title and verified project/Sprint context.
- Work category.
- Duration and running total toward 8h.
- Started timestamp with timezone.
- Worklog comment in concise business/engineering language.
- Evidence: Pi session, Herdr agent/pane, branch/commit, code paths, order/document, brand.
- Mapping and duration confidence.
- Existing-worklog duplicate check.
- Questions or unresolved details.

Group multiple activities under the same issue only when they genuinely belong to that issue. Preserve separate worklog entries when they represent distinct work sessions and the Jira integration supports this safely.

## 6. Approval and write

1. Present the complete draft and daily 8h reconciliation.
2. Obtain explicit user confirmation of the exact entries.
3. Create only approved worklogs.
4. Never edit or delete existing worklogs.
5. Re-read Jira worklogs and verify each created entry.
6. Report created IDs/links if available; distinguish success from unverified/failed writes.

## 7. Report

Save a Markdown report under the configured local report directory. Reports are local artifacts and must not be committed automatically.
