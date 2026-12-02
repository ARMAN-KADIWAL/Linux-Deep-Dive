# Lab 79 — Introduction to Load Balancing

Source: Lab 79.pdf; all pages reviewed from the private course folder. Independent source-based implementation; adaptations and validation scope are recorded below.

## Files

- [haproxy.cfg](haproxy.cfg)
- [traffic_test.py](traffic_test.py)
- [requirements.txt](requirements.txt)

## Run and verify

HAProxy example listens on 127.0.0.1:8080 and forwards to two loopback HTTP backends on 8081/8082. Start two dedicated web servers with distinct bodies in scratch directories, validate with haproxy -c -f haproxy.cfg, and run a foreground lab instance on free ports. Install requirements.txt in a venv; `python traffic_test.py --port 8080 --count 10` sends every request through the load-balancer endpoint, unlike the source's direct backend requests. Check counts, then stop one backend and verify health-check behavior in the actual lab. For the separate IPVS L4 exercise use a dedicated three-VM isolated topology and only lab-specific virtual service/real-server entries; verify ipvsadm -Ln, backend return path and remove the specific lab service afterward. Do not change host-wide forwarding or flush IPVS tables. Two tests passed: actual loopback requests to a synthetic alternating Python HTTP server (5/5 responses), and invalid count. HAProxy/IPVS binaries not available; no real balancing or failover claimed.

## Validation

2/2 scoped local checks passed. Applicable script syntax checked. Original course VM execution not verified.
