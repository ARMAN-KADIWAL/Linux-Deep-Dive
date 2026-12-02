# Lab 8 — AI for System Configuration in Linux

Source: Lab 8.pdf, reviewed in full from the private course folder. Independent source-based implementation; fixes and limitations are recorded below.

## Files

- [inventory.ini](inventory.ini)
- [ai_tools_research.md](ai_tools_research.md)
- [requirements.txt](requirements.txt)
- [tool_comparison.py](tool_comparison.py)
- [system_monitor.py](system_monitor.py)
- [config_analyzer.py](config_analyzer.py)
- [config_optimizer.py](config_optimizer.py)

## Run and validation

Install dependencies in a venv (`python3 -m venv .venv`, `source .venv/bin/activate`, `pip install -r requirements.txt`). Run tool_comparison.py, system_monitor.py --samples 10, config_analyzer.py, then config_optimizer.py. Each Python script ran locally; analyzer tested with synthetic fallback, optimizer with a fixture. The provided PDF's optimizer ending is truncated; independently completed as a review-only plan rather than automatically modifying CPU governors, swap or sysctl. Netdata/Ansible installation and real host tuning are unverified. Tool scores are illustrative. No production accuracy claim.

Run in the lab directory or a temporary copy. Generated outputs and secrets should not be committed.
