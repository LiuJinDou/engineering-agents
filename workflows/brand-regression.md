# Workflow: Brand Regression

1. Intake brand, Jira key, environment, and change set.
2. Read shared OMS scenarios and brand-specific rules from the private knowledge repository.
3. Inspect code diff and identify impacted flow stages.
4. Build a scenario matrix with expected results and evidence requirements.
5. Check test data; ask Brand Test Runner to prepare missing data when appropriate.
6. Execute authorized tests in the named environment.
7. Verify outcomes across relevant system boundaries.
8. Classify each case PASS, FAIL, or BLOCKED.
9. Link failures to evidence and create defect recommendations; do not create Jira issues or modify code unless separately authorized.
10. Return coverage, skipped cases, risks, and recommendation to Lead.

A regression is PASS only when all required scenarios pass and no critical required scenario is skipped. Otherwise use FAIL or BLOCKED and explain why.
