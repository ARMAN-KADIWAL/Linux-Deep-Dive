# Lab 37 — Setting Up 2nd IP Address (Sub Interface)

Source: Lab 37.pdf; all pages reviewed from the private course folder. Independent source-based code with documented adaptations.

## Files

- [add_subinterface.sh](add_subinterface.sh)
- [ifcfg-eth0:1](ifcfg-eth0%3A1)
- [interfaces](interfaces)

## Run and verify

Run `bash add_subinterface.sh eth0` for the three source-style addresses. For the actual change use an already prepared, independently verified isolated namespace `lab-test` as second argument. The script adds addresses to the primary interface and verifies them by label rather than treating an alias as a separate link. Ensure no address conflict; remove only lab-added addresses. The two optional persistence files are for legacy managers; the filename containing a colon is preserved from the Linux source and may not check out on Windows. Four local plan/input/mock cases passed; no actual address additions.

## Verification

4/4 scoped local execution checks passed; Bash syntax passed. Original course VM execution not verified.
