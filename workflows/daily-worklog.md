# Workflow: Daily Worklog

## Trigger and standard

- Trigger manually when the user asks, for example: "记录一下今天工时".
- Scope: bi-dev only; never scan VPS.
- Standard workday: **8h / 480 minutes**. This is a comparison baseline, not a required total or a cap.
- Record actual evidence-backed hours: less than 8h is valid; more than 8h is valid and overtime must be retained.
- Prepare a draft first. Jira writes require explicit approval.

## 1. Preconditions

- Verify host identity is bi-dev.
- Load local repository allowlist, Git identities, timezone, Jira connection, brand-support mappings, and Jira project defaults.
- Default project: **Integration (INT)**.
- Default generic daily-support issue: **INT-14409** (https://jira.i.uco.com/browse/INT-14409).
- Treat INT and INT-14409 as defaults, not exclusive constraints. Other Jira projects may be used when the evidence points there.
- Confirm Pi session history, Herdr activity, and Jira issue/worklog search can be inspected using the installed versions' supported commands/APIs.

## 2. Reconstruct the day's work

Build a chronological work timeline from:
- Pi sessions for the requested date: user prompts, agent actions, project context, task topics, issue keys, order/document numbers, brand names, and active intervals where they can be reliably determined.
- Herdr pane/agent activity: identify which agent/session/project was active. Pane lifetime alone is not work duration.
- Git: branch, commit, author, timestamp, hash, subject, changed paths, and relevant diff context.
- Jira: issues referenced by sessions/branches/commits and existing worklogs.
- User-provided non-code activities: incident triage, order investigation, meetings, reviews, communication, and support.

Do not assume an entire Pi session's elapsed time was active work. Remove idle gaps and duplicate/overlapping time. Git timestamps corroborate activity but never define duration.

## 3. Discover project and issue from evidence

For each work item:

1. Use a direct Jira key from branch, commit, session, or user context when available; verify issue scope.
2. For code changes without a key, inspect changed code and session context. Search **Integration (INT)** first, then broaden to other projects if code/module/feature evidence suggests it.
3. For order/exception investigation, identify order/document number and brand. Search the user's historical worklogs across projects for similar brand/order/exception descriptions; then inspect the candidate issue and configured brand-support mapping.
4. For unbranded daily support, use **INT-14409** as the default fallback after verifying the issue is still appropriate and active.
5. If evidence or historical worklogs indicate another project or issue, select that verified issue instead of forcing INT-14409.
6. If no reliable destination is found, put the activity in **待分配**. Do not discard it or assign it to an unrelated issue.

### Historical worklog lookup

- Search the user's historical Jira worklogs across projects when the available Jira MCP supports it.
- Prefer similar worklog comments, issue summaries/descriptions, brand/order identifiers, and recurring issue patterns.
- A practical initial lookback is 30-90 days; expand if the work pattern is infrequent.
- Verify the current issue details/status and that the new work actually belongs there.
- If cross-project worklog search is unavailable, state this and continue with other evidence. Do not pretend the lookup happened.

Never invent an issue key or rely on project membership alone.

## 4. Calculate actual duration

- Allocate only evidence-backed work intervals or user-confirmed durations.
- Do not calculate duration from commit count, diff size, or first-to-last commit time.
- Do not double-count concurrent/overlapping work.
- Do not auto-round.
- If actual work is below 8h, record the actual amount and show the difference from the 8h standard. Do not add filler.
- If actual work exceeds 8h, record the full actual amount and show the excess as overtime. Do not cap at 8h.
- If a duration is unknown, mark it as needing user confirmation; do not invent it.
- The total may be below, equal to, or above 8h.

## 5. Draft

For each Jira-mapped worklog show:
- Project, issue key/title, and verified project/Sprint context.
- Work category.
- Duration and running daily total.
- Started timestamp with timezone.
- Worklog comment in concise business/engineering language.
- Evidence: Pi session, Herdr agent/pane, branch/commit, code paths, order/document, brand, and historical-worklog match.
- Mapping and duration confidence.
- Existing-worklog duplicate check.
- Questions or unresolved details.

Show a separate **待分配** section for work without a verified Jira destination. Include activity, known brand/order/document, evidence, duration (or unknown), and why it has not been assigned. This is a draft bucket, not a Jira issue. Do not submit it to Jira unless a dedicated holding issue is explicitly configured and the user approves its use.

Group multiple activities under the same issue only when they genuinely belong to that issue. Preserve separate worklog entries when they represent distinct work sessions and the Jira integration supports this safely.

## 6. Approval and write

1. Present the complete draft, actual daily total, 8h standard comparison, overtime/shortfall, and 待分配 items.
2. Obtain explicit user confirmation of the exact Jira entries.
3. Create only approved Jira-mapped worklogs (or explicitly approved dedicated holding-issue entries, if configured).
4. Never edit or delete existing worklogs.
5. Re-read Jira worklogs and verify each created entry.
6. Report created IDs/links if available; distinguish success from unverified/failed writes.

## 7. Report

Save a Markdown report under the configured local report directory. Reports are local artifacts and must not be committed automatically.
