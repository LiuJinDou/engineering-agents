# Workflow: Daily Worklog

## Trigger

Manual user request to review a work date. Initial scope is bi-dev only.

## Preconditions

- Confirm host identity is bi-dev.
- Load the local repository allowlist and user Git identities.
- Confirm local timezone.
- Confirm Jira MCP connection and read permissions.
- Confirm report output directory exists and is local/ignored.

## Collection

For each allowlisted repository:
- Capture repository path, branch, and HEAD.
- List commits for the requested date and configured author identity.
- Capture hash, author/committer timestamps, subject, and changed paths.
- Inspect diffs only as needed to summarize the work.
- Extract Jira keys from branch and commit metadata.
- Mark unassociated work separately.

Do not scan unlisted directories. Do not count other contributors' commits as the user's work.

## Jira correlation

For each candidate issue:
- Read issue title and status.
- Confirm the branch/commit context matches the issue.
- Inspect existing worklogs to prevent duplicates.
- If issue mapping is uncertain, ask rather than guessing.

## Time and draft

Git history does not establish duration. Gather user-confirmed time or trustworthy session evidence. Where duration is missing, show "needs user input".

Create a draft with:
- Issue key/title
- Proposed duration
- Started timestamp + timezone
- Comment
- Evidence
- Confidence
- Duplicate check
- Questions/uncertainties

## Approval and write

1. Show the complete draft.
2. Obtain explicit confirmation for the exact entries.
3. Create only approved worklogs.
4. Do not edit or delete existing worklogs.
5. Re-read Jira worklogs and verify each created entry.
6. Report created IDs/links if available and any verification failures.

## Report

Save a Markdown report under the configured local report directory. Reports are local artifacts and must not be committed automatically.
