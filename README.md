# Linux Deep Dive

![Linux](https://img.shields.io/badge/Linux-System_Administration-FCC624?style=for-the-badge&logo=linux&logoColor=black) ![Bash](https://img.shields.io/badge/Bash-Automation-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white) ![Python](https://img.shields.io/badge/Python-Analytics-3776AB?style=for-the-badge&logo=python&logoColor=white)

Independent learning portfolio for Linux administration, networking, storage, security, web services and infrastructure monitoring. Inspired by the supplied Al Nafi lab objectives, not an official course resource or certification claim.

## Coverage and validation

| Metric | Count |
|---|---:|
| Numbered labs | 89 |
| Separate foundations exercises | 24 |
| Total documented exercises | 113 |
| Local Bash practicals passed | 40 |
| Synthetic Python scenarios passed | 10 |
| Bash syntax-only, VM runtime needed | 3 |
| VM runbooks not executed | 60 |

All 113 exercises have an individual objective-based guide. The 40 shell exercises and 10 synthetic scenarios are scoped independent implementations, **not confirmation that every original task was completed**. The source inventory contained 134 PDFs: 113 lab documents and 21 theory/reference PDFs. Original PDFs and personal watermarks are not published. Filename-based numbering is preserved; Lab 28 and 29 have mismatched internal titles.

## Start here

```bash
git clone https://github.com/ARMAN-KADIWAL/Linux-Deep-Dive.git
cd Linux-Deep-Dive
bash foundations/lab-01/practice.sh
bash labs/lab-03/practice.sh
python3 tools/metrics_lab.py 9
```

Practice scripts use temporary directories and clean up their own fixtures. Read each lab guide before running. Use a separate VM for network, partition, service and firewall changes; the repository does not automatically execute those tasks.

[Progress CSV](docs/progress.csv) · [Verification and limitations](docs/VERIFICATION.md)

## Foundations (24 exercises)

| Lab | Status |
|---|---|
| [01 — Navigating the Filesystem](foundations/lab-01/) | Local practical passed |
| [02 — Working with Directories](foundations/lab-02/) | Local practical passed |
| [03 — Managing Files](foundations/lab-03/) | Local practical passed |
| [04 — Using Text Editors](foundations/lab-04/) | Local practical passed |
| [05 — File Permissions Basics](foundations/lab-05/) | Local practical passed |
| [06 — Working with Ownership](foundations/lab-06/) | Local practical passed |
| [07 — Using Wildcards](foundations/lab-07/) | Local practical passed |
| [08 — Viewing File Contents](foundations/lab-08/) | Local practical passed |
| [09 — Working with Links](foundations/lab-09/) | Local practical passed |
| [10 — Understanding Shells](foundations/lab-10/) | Local practical passed |
| [11 — Environment Variables](foundations/lab-11/) | Local practical passed |
| [12 — Basic Shell Scripting](foundations/lab-12/) | Local practical passed |
| [13 — Using Piping and Redirection](foundations/lab-13/) | Local practical passed |
| [14 — Basic Process Management](foundations/lab-14/) | Local practical passed |
| [15 — Job Control Basics](foundations/lab-15/) | Local practical passed |
| [16 — Using Aliases](foundations/lab-16/) | Local practical passed |
| [17 — Network Tools Overview](foundations/lab-17/) | Local practical passed |
| [18 — Archiving with tar](foundations/lab-18/) | Local practical passed |
| [19 — Compressing with gzip and bzip2](foundations/lab-19/) | Local practical passed |
| [20 — Working with zip/unzip](foundations/lab-20/) | Local practical passed |
| [21 — Package Management: APT](foundations/lab-21/) | Local practical passed |
| [22 — Package Management: YUM/DNF](foundations/lab-22/) | VM runbook; not executed |
| [23 — System Hardware Information](foundations/lab-23/) | Local practical passed |
| [24 — Disk Usage and File Size](foundations/lab-24/) | Local practical passed |

## Numbered Linux Deep Dive labs (89 exercises)

| Lab | Status |
|---|---|
| [01 — Introduction to Linux Basic Commands](labs/lab-01/) | Local practical passed |
| [02 — Understanding Linux File Systems](labs/lab-02/) | Local practical passed |
| [03 — Working with File Management Tools](labs/lab-03/) | Local practical passed |
| [04 — Working with Text Files](labs/lab-04/) | Local practical passed |
| [05 — Managing Log Files in Linux](labs/lab-05/) | Local practical passed |
| [06 — Permissions and User Management](labs/lab-06/) | Local practical passed |
| [07 — Introduction to Bash Shell Scripting](labs/lab-07/) | Local practical passed |
| [08 — AI for System Configuration in Linux](labs/lab-08/) | Synthetic demo passed |
| [09 — AI for Log Analysis](labs/lab-09/) | Synthetic demo passed |
| [10 — Case Study: Leveraging AI for Linux Administration](labs/lab-10/) | Synthetic demo passed |
| [11 — Introduction to YUM Package Manager](labs/lab-11/) | VM runbook; not executed |
| [12 — Managing Package Dependencies with YUM](labs/lab-12/) | VM runbook; not executed |
| [13 — Setting Up Repositories for YUM](labs/lab-13/) | VM runbook; not executed |
| [14 — Installing, Removing, and Updating Packages with YUM](labs/lab-14/) | VM runbook; not executed |
| [15 — Searching for Packages with YUM](labs/lab-15/) | VM runbook; not executed |
| [16 — Using RPM Commands for Package Management](labs/lab-16/) | VM runbook; not executed |
| [17 — Installing a Package with YUM and RPM](labs/lab-17/) | VM runbook; not executed |
| [18 — Querying and Verifying a Package](labs/lab-18/) | VM runbook; not executed |
| [19 — Removing Packages with YUM and RPM](labs/lab-19/) | VM runbook; not executed |
| [20 — Compiling Software from Source Code](labs/lab-20/) | Local practical passed |
| [21 — Booting into Single-User Mode](labs/lab-21/) | VM runbook; not executed |
| [22 — System Performance Reporting](labs/lab-22/) | Local practical passed |
| [23 — Managing Processes](labs/lab-23/) | Local practical passed |
| [24 — Checking and Changing Run Levels](labs/lab-24/) | VM runbook; not executed |
| [25 — Copying Files Between Systems](labs/lab-25/) | Local practical passed |
| [26 — Managing User Permissions with Sudoers](labs/lab-26/) | VM runbook; not executed |
| [27 — Automating System Performance Optimization](labs/lab-27/) | Synthetic demo passed |
| [28 — Creating a Resource Management Dashboard](labs/lab-28/) | Synthetic demo passed |
| [29 — Case Study: Implementing an Automated Linux Admin System](labs/lab-29/) | Synthetic demo passed |
| [30 — Configuring Networking in Linux](labs/lab-30/) | VM runbook; not executed |
| [31 — Networking with DHCP](labs/lab-31/) | VM runbook; not executed |
| [32 — Networking with Static IP Address](labs/lab-32/) | VM runbook; not executed |
| [33 — Configuring DNS Server Address](labs/lab-33/) | Local practical passed |
| [34 — Setting Up Gateway Address](labs/lab-34/) | VM runbook; not executed |
| [35 — Checking Basic Connectivity](labs/lab-35/) | Syntax passed; VM runtime required |
| [36 — Configuring Static Route](labs/lab-36/) | VM runbook; not executed |
| [37 — Setting Up 2nd IP Address (Sub Interface)](labs/lab-37/) | VM runbook; not executed |
| [38 — Ifup and Ifdown Commands](labs/lab-38/) | VM runbook; not executed |
| [39 — Understanding Partitions](labs/lab-39/) | Local practical passed |
| [40 — Managing Partitions](labs/lab-40/) | VM runbook; not executed |
| [41 — Creating Partitions](labs/lab-41/) | VM runbook; not executed |
| [42 — Creating File Systems](labs/lab-42/) | Syntax passed; VM runtime required |
| [43 — Identifying File System Types](labs/lab-43/) | Syntax passed; VM runtime required |
| [44 — Mounting File Systems](labs/lab-44/) | VM runbook; not executed |
| [45 — Configuring Permanent Mount Points](labs/lab-45/) | Local practical passed |
| [46 — Managing Unmounted File Systems](labs/lab-46/) | VM runbook; not executed |
| [47 — Configuring Logical Volume Manager (LVM)](labs/lab-47/) | VM runbook; not executed |
| [48 — Overview of Linux Services](labs/lab-48/) | VM runbook; not executed |
| [49 — Time Synchronization with Chrony](labs/lab-49/) | VM runbook; not executed |
| [50 — Configuring SSH for Remote Access](labs/lab-50/) | VM runbook; not executed |
| [51 — Passwordless SSH Authentication](labs/lab-51/) | VM runbook; not executed |
| [52 — Configuring NFS File Services](labs/lab-52/) | VM runbook; not executed |
| [53 — Configuring Samba File Services](labs/lab-53/) | VM runbook; not executed |
| [54 — Scheduling Tasks with Cron](labs/lab-54/) | Local practical passed |
| [55 — Configuring a DHCP Server](labs/lab-55/) | VM runbook; not executed |
| [56 — AI-Enhanced Linux Service Configuration and Automation](labs/lab-56/) | Synthetic demo passed |
| [57 — Introduction to Firewall](labs/lab-57/) | VM runbook; not executed |
| [58 — Configuring Iptables and Firewalld](labs/lab-58/) | VM runbook; not executed |
| [59 — Introduction to Open Source Antivirus](labs/lab-59/) | VM runbook; not executed |
| [60 — Introduction to rkhunter](labs/lab-60/) | VM runbook; not executed |
| [61 — Scanning and Dealing with Open Ports](labs/lab-61/) | Local practical passed |
| [62 — Securing the SSH Protocol](labs/lab-62/) | VM runbook; not executed |
| [63 — Automating Firewall Rules with Scripts](labs/lab-63/) | VM runbook; not executed |
| [64 — AI-Driven Threat Detection and Security Automation](labs/lab-64/) | Synthetic demo passed |
| [65 — Final Project - Linux Security Automation](labs/lab-65/) | VM runbook; not executed |
| [66 — Understanding Web Servers](labs/lab-66/) | VM runbook; not executed |
| [67 — Setting Up a Basic Apache Server](labs/lab-67/) | VM runbook; not executed |
| [68 — Configuring Apache with SSL](labs/lab-68/) | Local practical passed |
| [69 — SSL Certificates in a Real-world Scenario](labs/lab-69/) | VM runbook; not executed |
| [70 — Configuring Virtual Hosts on Apache](labs/lab-70/) | VM runbook; not executed |
| [71 — Installing MySQL Server](labs/lab-71/) | VM runbook; not executed |
| [72 — Managing MySQL Databases with PhpMyAdmin](labs/lab-72/) | VM runbook; not executed |
| [73 — Installing and Configuring Squid Proxy Server](labs/lab-73/) | VM runbook; not executed |
| [74 — Basic Configuration and Real-world Scenario of Squid](labs/lab-74/) | VM runbook; not executed |
| [75 — Introduction to Bonding and Teaming](labs/lab-75/) | VM runbook; not executed |
| [76 — Setting Up Teaming Network](labs/lab-76/) | VM runbook; not executed |
| [77 — Introduction to Failover](labs/lab-77/) | VM runbook; not executed |
| [78 — Setting Up Failover Network](labs/lab-78/) | VM runbook; not executed |
| [79 — Introduction to Load Balancing](labs/lab-79/) | VM runbook; not executed |
| [80 — Setting Up Load Balancer Network](labs/lab-80/) | VM runbook; not executed |
| [81 — AI-Driven High Availability Configuration](labs/lab-81/) | Synthetic demo passed |
| [82 — Nagios Installation](labs/lab-82/) | VM runbook; not executed |
| [83 — Installing Pnp4Nagios](labs/lab-83/) | VM runbook; not executed |
| [84 — Installing NRPE Agent](labs/lab-84/) | VM runbook; not executed |
| [85 — NRPE Process and Port Understanding](labs/lab-85/) | VM runbook; not executed |
| [86 — Adding a Linux Client to Nagios](labs/lab-86/) | VM runbook; not executed |
| [87 — Troubleshooting Nagios and NRPE](labs/lab-87/) | VM runbook; not executed |
| [88 — Setting Up Docker Containers Monitoring](labs/lab-88/) | VM runbook; not executed |
| [89 — AI-Powered Predictive Monitoring and Anomaly Detection](labs/lab-89/) | Synthetic demo passed |
