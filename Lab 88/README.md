# Lab 88 — Setting Up Docker Containers Monitoring

Source: Lab 88.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [check_docker.py](check_docker.py)
- [add_docker_monitoring.sh](add_docker_monitoring.sh)
- [docker.cfg](docker.cfg)
- [commands.cfg](commands.cfg)

## Run and verify

Use a dedicated Docker/Nagios VM. Create a controlled lab-web container using a trusted image and explicit lab-only networking. Run `python3 check_docker.py lab-web` as an operator already authorized to inspect Docker. The independently authored plugin returns Nagios 0/2/3 for running/stopped/unknown. `bash add_docker_monitoring.sh lab-web > candidate.cfg` generates objects for explicitly selected lab containers (including stopped ones), rather than overwriting live objects or enumerating all containers. Review commands.cfg and docker.cfg, ensure unique host and service definitions, validate with Nagios -v and reload only after review. Docker socket access is privileged: do not grant unrestricted Docker access to the monitoring account; use a narrowly designed, administrator-reviewed inspection mechanism. Resource metrics remain a manual extension: inspect `docker stats --no-stream lab-web` on the isolated VM. Six local cases passed using mocked Docker and real config text comparison. Actual container operation, resource metrics integration and Nagios deployment pending.

## Validation

6/6 scoped local cases passed; applicable Bash/Python syntax checked. Original course VM execution not verified.
