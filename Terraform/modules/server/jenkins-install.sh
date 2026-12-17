#!/bin/bash
set -euxo pipefail

# Install Java and required utilities
dnf install -y wget fontconfig java-21-amazon-corretto curl unzip

# Install Jenkins repository and package
wget -O /etc/yum.repos.d/jenkins.repo \
  https://pkg.jenkins.io/rpm-stable/jenkins.repo

rpm --import https://pkg.jenkins.io/rpm-stable/jenkins.io-2026.key
dnf install -y jenkins

# Install Docker
dnf install -y docker
systemctl enable --now docker

# Allow Jenkins to use Docker
usermod -aG docker jenkins

# Install AWS CLI v2 if not already installed
if ! command -v aws >/dev/null 2>&1; then
    cd /tmp
    curl -fsSL "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" \
      -o awscliv2.zip
    unzip -q awscliv2.zip
    ./aws/install
    rm -rf aws awscliv2.zip
fi

aws --version

# Start Jenkins
systemctl daemon-reload
systemctl enable --now jenkins
systemctl restart jenkins
