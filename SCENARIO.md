# Scenario: one product, six tools

A team ships a product with a website, an Android app and an AI assistant. Here is where each tool earns its place, in pipeline order.

## 1. Before code is committed: JS Secret Hunter

The pre-commit hook scans staged files and blocks a commit that introduces a secret. In CI, `scan-git-history` with an expiring baseline fails only on new secrets, so legacy findings are tracked with a reason and an expiry date instead of being silently ignored forever.

## 2. Before the Android release: APK Auditor

Each release APK is audited without running it: exported components, deep links, cleartext traffic, signing scheme, trackers and permission risk. `diff` against the previous release fails the pipeline when a new high-risk permission or exported component appears.

## 3. Before the web release: APEX and CSRF Hunter

APEX crawls the staging site with an authenticated profile, extracts JS endpoints, fingerprints the stack and checks CORS, SRI, mixed content and exposed files. CSRF Hunter then focuses on forms, token strength and rotation, session cookie SameSite and JSON/GraphQL signals. Both gate CI with `--fail-on high` and publish SARIF to the code-scanning tab.

## 4. After deployment: SentinelScope

SentinelScope grades the public posture: CSP, HSTS, isolation headers, TLS certificate, DNS SPF/DMARC/CAA and redirect chains. Monitor mode compares against the last good report and alerts only on serious regression, and the SVG grade badge goes in the project README.

## 5. Before the AI assistant ships: AgentRedTeam

The assistant is measured against 48 prompt-injection attacks in 9 categories, including Arabic, with multi-turn conversations, adaptive retries after refusal, obfuscation variants and a canary that must never leak. A run diff against the previous release fails CI on regression, and target errors are reported as untested, never as resistance.

## 6. Every release: diff, don't re-read

Each tool compares against its previous report, so reviewers read only what changed: new findings, fixed findings and severity changes. Confidence tiers keep the noise down: `confirmed` and `likely` gate the pipeline, `needs-review` goes to a human.

## Running it locally

`pipeline.sh` in this repo shows the command sequence with placeholder targets. Replace the URLs and paths with systems you own or are authorized to test.
