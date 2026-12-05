#!/bin/bash
# Minimal Fedora dev box, mirroring the user-installed set on fc44.
set -e

sudo systemctl enable --now sshd
sudo firewall-cmd --permanent --add-service=ssh && sudo firewall-cmd --reload

# Groups are not on fc44; they add clang, valgrind, autotools etc.
# Unversioned python3/nodejs: fc44's python3.12/nodejs22 may not exist on newer releases.
sudo dnf install -y @c-development @development-tools \
  gcc gcc-c++ make cmake ninja-build gdb ddd pkgconf-pkg-config sqlite sqlite-devel \
  python3 python3-ipython nodejs uv \
  git gitk gh meld emacs vim-enhanced \
  curl wget2-wget rsync tree htop jc lsof which file bc unzip zip dos2unix symlinks bash-completion pinfo fpaste \
  socat tcpreplay wireshark tcpdump nmap-ncat mtr bind-utils whois minicom \
  compsize btrfs-progs
