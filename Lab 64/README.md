# Lab 64 — AI-Driven Threat Detection and Security Automation

Source: Lab 64.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and test boundaries are documented below.

## Files

- [auto_patch.py](auto_patch.py)
- [log_analyzer.py](log_analyzer.py)
- [requirements.txt](requirements.txt)

## Run and verify

Create a venv and install requirements.txt. Run `python log_analyzer.py` to fit IsolationForest to synthetic per-window failed-login counts. The 12-row fixture replaces the source's two-row example and is not a validated production threat detector. `python auto_patch.py` reports a review requirement; `--simulate` requests an APT simulation only. Do not claim that a generic package upgrade remediates a particular CVE. Check official advisories and actual package versions before making reviewed VM changes. Wazuh, OSSEC and Suricata are security monitoring/detection tools; do not assume their core features are AI. Review current official deployment documentation in an authorized VM rather than running the source's historical installer blindly. Three local checks passed, including actual synthetic model execution; APT was mocked. Wazuh deployment, real incident detection, cron and patching untested.

## Validation

3/3 scoped local checks passed. Script syntax checked. Original course VM execution not verified.
