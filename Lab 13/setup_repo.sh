#!/bin/bash
set -euo pipefail
repo_dir=/opt/myrepo
repo_file=/etc/yum.repos.d/myrepo.repo
key=/etc/pki/rpm-gpg/RPM-GPG-KEY-myrepo
case ${1:---plan} in
    --plan) echo "Plan: generate metadata in $repo_dir and install $repo_file with signature checks"; exit 0 ;;
    --apply) ;;
    *) exit 2 ;;
esac
[[ -r $key ]] || { echo 'Install the trusted repository public key first' >&2; exit 1; }
[[ -d $repo_dir ]] || { echo 'Stage trusted RPMs in /opt/myrepo first' >&2; exit 1; }
shopt -s nullglob
packages=("$repo_dir"/*.rpm)
((${#packages[@]})) || { echo 'No RPMs staged' >&2; exit 1; }
for package in "${packages[@]}"; do rpm -K "$package"; done
if ! command -v createrepo_c >/dev/null; then sudo yum install createrepo_c; fi
sudo createrepo_c "$repo_dir"
sudo install -m 644 "$(dirname "$0")/myrepo.repo" "$repo_file"
yum repolist
