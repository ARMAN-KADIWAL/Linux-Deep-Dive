# Lab 23 — Managing Processes

Source: Lab 23.pdf; all pages reviewed from the private course folder. Source-based independent implementation with documented safety and correctness adaptations.

## Files

- [long_running_script.py](long_running_script.py)
- [priority_manager.sh](priority_manager.sh)
- [process_killer.sh](process_killer.sh)

## Run and verify

Use `sleep 60 &` in a dedicated test shell or start `python3 long_running_script.py`; the latter is an original fixture for the source's referenced script. Use `ps`, `top`, `htop`, `pgrep -l sleep`, `bash priority_manager.sh` or `bash process_killer.sh sleep` against the specific owned child PID only. The killer requires an exact simple process name and selected PID with confirmation; sends TERM rather than bulk SIGKILL. Priority script fixes the extra fi and validates inputs. Five local cases passed: child renice, invalid nice value, cancellation, real child TERM, Python fixture startup. Interactive top/htop not tested.

## Verification

5/5 scoped local checks passed. Script syntax or configuration structure checked where applicable. Original course VM completion is not independently verified.
