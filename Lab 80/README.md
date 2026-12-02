# Lab 80 — Setting Up Load Balancer Network

Source: Lab 80.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [lb_automation.sh](lb_automation.sh)
- [haproxy.cfg](haproxy.cfg)
- [backend1/index.html](backend1/index.html)
- [backend2/index.html](backend2/index.html)

## Run and verify

Use `bash lb_automation.sh 127.0.0.1:8081 127.0.0.1:8082 8080 > candidate.cfg` to generate a configuration, then validate it with haproxy -c -f candidate.cfg on a dedicated VM. Serve the two included HTML files from separate Nginx/Apache test instances on the specified private ports. For a three-VM lab adapt backend addresses and the frontend bind address to the private topology, inspect firewall and preserve management access. Review the config before deployment and test repeated requests through the balancer, backend outage and recovery. The script does not overwrite /etc/haproxy or restart services; admin statistics are not exposed. Four generator and invalid-endpoint/port checks passed, including exact comparison with the sample config. Actual HAProxy validation, Nginx deployment, statistics and health-check failover pending.

## Validation

4/4 scoped local checks passed. Applicable script syntax checked. Original course VM execution not verified.
