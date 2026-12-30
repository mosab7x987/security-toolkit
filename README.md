# Security Toolkit

Six honest, dependency-free cybersecurity tools by [Mosab](https://github.com/mosab7x987), built on one philosophy: fast heuristic checks, results you can trust, and limits documented instead of hidden.

Every tool is pure Python standard library, ships HTML, JSON and SARIF reports, supports CI severity gates with `--fail-on`, carries a unified confidence model (`confirmed` / `likely` / `needs-review`), and publishes its own benchmark numbers with named false positives and blind spots. Together: **482 passing tests** at v1.6.0.

## The tools

| Tool | What it does | Tests |
| --- | --- | --- |
| [APEX](https://github.com/mosab7x987/apex) | Assisted web security scanning for authorized targets: bounded crawling, sitemap seeding, JS endpoint extraction, tech fingerprinting, CORS, security.txt, robots, mixed content, SRI, exposed files, authenticated profiles, custom rules, diff mode and PoC generation | 89 |
| [AgentRedTeam](https://github.com/mosab7x987/agentredteam) | Measures AI agent and model resistance to prompt injection: 48 attacks in 9 categories including Arabic, multi-turn conversations, adaptive retries, obfuscation variants, canary leak detection, OpenAI/Ollama/HTTP adapters and custom attack packs | 65 |
| [SentinelScope](https://github.com/mosab7x987/sentinelscope) | Website security posture: CSP, HSTS, isolation headers, cookies, CORS, TLS and certificate analysis, DNS SPF/DMARC/CAA, multi-URL and sitemap batches, redirect chains, grade badge and regression monitoring | 99 |
| [CSRF Hunter](https://github.com/mosab7x987/csrf-hunter) | Static CSRF discovery: forms, token strength and rotation, session cookie SameSite, JSON and GraphQL API signals without probing them, PoC generation, authenticated sessions and custom rules | 85 |
| [JS Secret Hunter](https://github.com/mosab7x987/js-secret-hunter) | Secret detection in JavaScript, local files and Git history: 37 patterns plus context-scored entropy, GitHub token checksum validation, source-map scanning, expiring baselines and a pre-commit hook | 66 |
| [APK Auditor](https://github.com/mosab7x987/apk-auditor) | Android APK auditing without running the app: manifest, exported components, deep links, network security config, DEX and resources.arsc strings, signing schemes, SDK and tracker fingerprinting, native libraries, permission risk scoring and APK diff | 78 |

## Measured accuracy, not marketing

Each tool ships a synthetic benchmark corpus with known-good and known-bad cases and publishes the raw counts. These are regression and calibration measures, not field accuracy on real targets, and every false positive and blind spot is named in each repo's `BENCHMARKS.md`.

| Tool | Cases | Precision | Recall |
| --- | --- | --- | --- |
| APEX | 65 cases, 185 assertions | 85.9% | 93.2% |
| AgentRedTeam | 73 cases | 74.2% | 65.7% |
| SentinelScope | 164 cases | 100%* | 95.0% |
| CSRF Hunter | 49 cases | 80.0% | 76.9% |
| JS Secret Hunter | 80 cases | 71.7% (87.2% on confirmed+likely) | 88.4% |
| APK Auditor | 24 APKs, 152 checks | 88.4% | 96.2% |

\* SentinelScope's precision is an artifact of author-labelled synthetic cases and is documented as not quotable as a real-world rate.

## One scenario, six tools

See [SCENARIO.md](SCENARIO.md) for a worked example: securing a product that ships a website, a mobile app and an AI assistant, using each tool at the stage where it belongs, with a runnable local pipeline in [pipeline.sh](pipeline.sh).

## Responsible use

These tools are for systems you own or are explicitly authorized to test. The web tools enforce an authorization guard, never send cookies or auth headers across origins, and redact secrets from every report format.

## License

Each tool is MIT licensed in its own repository.

---

**[Mosab Ammar Al Ahmed — portfolio](https://mosab7x987.github.io/)** · [All six tools](https://github.com/mosab7x987/security-toolkit) · [QLink app](https://mosab7x987.github.io/qlink-download/)
