#!/bin/bash
set -euxo pipefail

# Install Java and required packages
dnf install -y wget fontconfig java-21-amazon-corretto

# Install Jenkins
wget -O /etc/yum.repos.d/jenkins.repo \
  https://pkg.jenkins.io/rpm-stable/jenkins.repo

rpm --import https://pkg.jenkins.io/rpm-stable/jenkins.io-2026.key

dnf install -y jenkins

# Install and enable Docker
dnf install -y docker
systemctl enable --now docker

# Allow Jenkins to use Docker
usermod -aG docker jenkins

# Start Jenkins
systemctl daemon-reload
systemctl enable --now jenkins
systemctl restart jenkins
