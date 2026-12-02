# Linux Deep Dive

Linux system administration and automation learning portfolio by ARMAN-KADIWAL.

## Rebuild status

The repository is being rebuilt in the same source-file-per-lab structure as the Python Deep Dive portfolio. The original generic practice/runbook layout has been removed from the active tree. All 89 numbered labs (1–89) now have source-based folders; the 24 separate foundation exercises remain to be implemented. Lab 21 is a manual exercise with no source program. No placeholders or copied course PDFs.

| Metric | Result |
|---|---:|
| Numbered labs rebuilt (including manual Lab 21) | 89 / 89 |
| Separate foundation exercises rebuilt | 0 / 24 |
| Actual source/config/data files | 194 |
| Bash syntax checks | 92 / 92 |
| Python syntax checks | 27 / 27 |
| PHP syntax checks | 1 / 1 |
| Local checks (runtime, dry-run, mock and config cases) | 309 / 309 |
| Dependency-blocked scripts | 2 |

## Lab index

| Lab | Topic | Validation scope |
|---|---|---|
| [Lab 1](Lab%201/) | Introduction to Linux Basic Commands | Included scripts tested locally |
| [Lab 2](Lab%202/) | Understanding Linux File Systems | Included scripts tested locally |
| [Lab 3](Lab%203/) | Working with File Management Tools | Included scripts tested locally |
| [Lab 4](Lab%204/) | Working with Text Files | Included scripts tested locally |
| [Lab 5](Lab%205/) | Managing Log Files in Linux | Included scripts tested locally |
| [Lab 6](Lab%206/) | Permissions and User Management | Dry-run for host changes |
| [Lab 7](Lab%207/) | Introduction to Bash Shell Scripting | Dry-run for host changes |
| [Lab 8](Lab%208/) | AI for System Configuration in Linux | Runtime; optimizer is plan only |
| [Lab 9](Lab%209/) | AI for Log Analysis | Partial; PyOD pending |
| [Lab 10](Lab%2010/) | Case Study: Leveraging AI for Linux Administration | Partial; TensorFlow pending |
| [Lab 11](Lab%2011/) | Introduction to YUM Package Manager | Mock/plan checks; RPM VM pending |
| [Lab 12](Lab%2012/) | Managing Package Dependencies with YUM | Mock/plan checks; RPM VM pending |
| [Lab 13](Lab%2013/) | Setting Up Repositories for YUM | Plan/config only; RPM VM pending |
| [Lab 14](Lab%2014/) | Installing, Removing, and Updating Packages with YUM | Mock/plan checks; RPM VM pending |
| [Lab 15](Lab%2015/) | Searching for Packages with YUM | Mock/plan checks; RPM VM pending |
| [Lab 16](Lab%2016/) | Using RPM Commands for Package Management | Mock/plan checks; RPM VM pending |
| [Lab 17](Lab%2017/) | Installing a Package with YUM and RPM | Mock/plan checks; RPM VM pending |
| [Lab 18](Lab%2018/) | Querying and Verifying a Package | Mock/plan checks; RPM VM pending |
| [Lab 19](Lab%2019/) | Removing Packages with YUM and RPM | Mock/plan checks; RPM VM pending |
| [Lab 20](Lab%2020/) | Compiling Software from Source Code | Local C build fixture; Apache pending |
| [Lab 21](Lab%2021/) | Booting into Single-User Mode | Manual VM pending |
| [Lab 22](Lab%2022/) | System Performance Reporting | Local CSV checks |
| [Lab 23](Lab%2023/) | Managing Processes | Local child process checks |
| [Lab 24](Lab%2024/) | Checking and Changing Run Levels | Plan only; VM pending |
| [Lab 25](Lab%2025/) | Copying Files Between Systems | Local files; mock SSH |
| [Lab 26](Lab%2026/) | Managing User Permissions with Sudoers | Local visudo; install pending |
| [Lab 27](Lab%2027/) | Automating System Performance Optimization | Local ML and child priority; service pending |
| [Lab 28](Lab%2028/) | Creating a Resource Management Dashboard | Local dashboard and alerts |
| [Lab 29](Lab%2029/) | Case Study: Implementing an Automated Linux Admin System | Local fixture automation |
| [Lab 30](Lab%2030/) | Configuring Networking in Linux | Config parse; live network pending |
| [Lab 31](Lab%2031/) | Networking with DHCP | Inventory/plan; DHCP pending |
| [Lab 32](Lab%2032/) | Networking with Static IP Address | Config generation; apply pending |
| [Lab 33](Lab%2033/) | Configuring DNS Server Address | Mock DNS checks |
| [Lab 34](Lab%2034/) | Setting Up Gateway Address | Mock route dispatch |
| [Lab 35](Lab%2035/) | Checking Basic Connectivity | Mock ICMP; live ping blocked |
| [Lab 36](Lab%2036/) | Configuring Static Route | Mock route management |
| [Lab 37](Lab%2037/) | Setting Up 2nd IP Address (Sub Interface) | Mock address management |
| [Lab 38](Lab%2038/) | Ifup and Ifdown Commands | Mock ifupdown plans |
| [Lab 39](Lab%2039/) | Understanding Partitions | Live read-only inventory; fdisk pending |
| [Lab 40](Lab%2040/) | Managing Partitions | Plan/refusal; VM partitioning pending |
| [Lab 41](Lab%2041/) | Creating Partitions | Plan/refusal; fdisk pending |
| [Lab 42](Lab%2042/) | Creating File Systems | Plan/refusal; mkfs pending |
| [Lab 43](Lab%2043/) | Identifying File System Types | Read-only inventory + mock |
| [Lab 44](Lab%2044/) | Mounting File Systems | Plan/refusal; mounting pending |
| [Lab 45](Lab%2045/) | Configuring Permanent Mount Points | Mock UUID/type checks; fstab candidate |
| [Lab 46](Lab%2046/) | Managing Unmounted File Systems | Read-only inventory + mock |
| [Lab 47](Lab%2047/) | Configuring Logical Volume Manager (LVM) | Plan/refusal; LVM pending |
| [Lab 48](Lab%2048/) | Overview of Linux Services | Mock service dispatch |
| [Lab 49](Lab%2049/) | Time Synchronization with Chrony | Mock Chrony checks |
| [Lab 50](Lab%2050/) | Configuring SSH for Remote Access | SSH candidate generation |
| [Lab 51](Lab%2051/) | Passwordless SSH Authentication | Mock SSH/plan; remote pending |
| [Lab 52](Lab%2052/) | Configuring NFS File Services | Export/mount candidates |
| [Lab 53](Lab%2053/) | Configuring Samba File Services | Mock service/plan |
| [Lab 54](Lab%2054/) | Scheduling Tasks with Cron | Real local backup and cleanup |
| [Lab 55](Lab%2055/) | Configuring a DHCP Server | Mock DHCP validation |
| [Lab 56](Lab%2056/) | AI-Enhanced Linux Service Configuration and Automation | Real synthetic ML; review only |
| [Lab 57](Lab%2057/) | Introduction to Firewall | Firewall plans |
| [Lab 58](Lab%2058/) | Configuring Iptables and Firewalld | Firewall plans |
| [Lab 59](Lab%2059/) | Introduction to Open Source Antivirus | Mock ClamAV scans |
| [Lab 60](Lab%2060/) | Introduction to rkhunter | Mock rkhunter scans |
| [Lab 61](Lab%2061/) | Scanning and Dealing with Open Ports | Local inventory; mocked scan |
| [Lab 62](Lab%2062/) | Securing the SSH Protocol | SSH candidate only |
| [Lab 63](Lab%2063/) | Automating Firewall Rules with Scripts | Connection-count fixture review |
| [Lab 64](Lab%2064/) | AI-Driven Threat Detection and Security Automation | Real synthetic ML; mock APT |
| [Lab 65](Lab%2065/) | Final Project - Linux Security Automation | Inventory and mock scans |
| [Lab 66](Lab%2066/) | Understanding Web Servers | Mock service dispatch |
| [Lab 67](Lab%2067/) | Setting Up a Basic Apache Server | Real isolated Apache HTTP |
| [Lab 68](Lab%2068/) | Configuring Apache with SSL | Real certificate and HTTPS |
| [Lab 69](Lab%2069/) | SSL Certificates in a Real-world Scenario | Mock Certbot renewal |
| [Lab 70](Lab%2070/) | Configuring Virtual Hosts on Apache | Real virtual-host routing + staged config |
| [Lab 71](Lab%2071/) | Installing MySQL Server | Distro installation plans |
| [Lab 72](Lab%2072/) | Managing MySQL Databases with PhpMyAdmin | Plan/refusal + PHP lint |
| [Lab 73](Lab%2073/) | Installing and Configuring Squid Proxy Server | ACL candidates |
| [Lab 74](Lab%2074/) | Basic Configuration and Real-world Scenario of Squid | Real scratch gzip archives |
| [Lab 75](Lab%2075/) | Introduction to Bonding and Teaming | Bonding plans |
| [Lab 76](Lab%2076/) | Setting Up Teaming Network | Mock team state + JSON |
| [Lab 77](Lab%2077/) | Introduction to Failover | Failover snapshots |
| [Lab 78](Lab%2078/) | Setting Up Failover Network | Read-only monitor fixtures |
| [Lab 79](Lab%2079/) | Introduction to Load Balancing | Real HTTP client; synthetic balancer |
| [Lab 80](Lab%2080/) | Setting Up Load Balancer Network | HAProxy candidate generator |
| [Lab 81](Lab%2081/) | AI-Driven High Availability Configuration | Real synthetic forecast; simulation only |
| [Lab 82](Lab%2082/) | Nagios Installation | Installation plan/refusal |
| [Lab 83](Lab%2083/) | Installing Pnp4Nagios | Real archive digest checks |
| [Lab 84](Lab%2084/) | Installing NRPE Agent | NRPE configuration candidates |
| [Lab 85](Lab%2085/) | NRPE Process and Port Understanding | Real TCP probe; mock process |
| [Lab 86](Lab%2086/) | Adding a Linux Client to Nagios | Client candidate generation |
| [Lab 87](Lab%2087/) | Troubleshooting Nagios and NRPE | Mock services; log fixtures |
| [Lab 88](Lab%2088/) | Setting Up Docker Containers Monitoring | Mock container checks |
| [Lab 89](Lab%2089/) | AI-Powered Predictive Monitoring and Anomaly Detection | Real synthetic ML and plugin status |

## Use

Read each lab's README; run scripts from its folder or a disposable copy. Privileged tasks require a separate authorized VM and explicit --apply. No live course-completion, full manual-task execution or production deployment claim. No personal watermark or private course handout is redistributed.

[Verification details](docs/VERIFICATION.md)
