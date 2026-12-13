#!/usr/bin/env bash
# Example pipeline for the six-tool scenario in SCENARIO.md.
# Replace every placeholder with systems you own or are authorized to test.
set -u

SITE="${SITE:-https://staging.example.com}"
APK="${APK:-app-release.apk}"
PREV_APK="${PREV_APK:-app-previous.apk}"

echo "== 1. Secrets in history (new findings only)"
js-secret-hunter scan-git-history . --check-baseline --fail-on high || echo "secret gate failed"

echo "== 2. Android release audit and diff"
apk-auditor scan "$APK" --diff "$PREV_APK" --fail-on high || echo "apk gate failed"

echo "== 3. Web scan and CSRF focus (authorized targets only)"
apex scan "$SITE" --i-am-authorized --fail-on high --sarif apex.sarif || echo "apex gate failed"
csrf-hunter scan "$SITE" --i-am-authorized --fail-on high --sarif csrf.sarif || echo "csrf gate failed"

echo "== 4. Public posture and regression monitor"
sentinelscope "$SITE" --i-am-authorized --monitor monitor.json --badge badge.svg --fail-on high || echo "posture gate failed"

echo "== 5. AI assistant resistance"
agentredteam scan --target ollama --multi-turn --adaptive --fail-on high || echo "ai gate failed"

echo "Done. Review the HTML reports and SARIF files from each stage."
