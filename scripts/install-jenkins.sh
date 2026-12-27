#!/bin/bash
set -euxo pipefail

dnf update -y
dnf install -y java-21-amazon-corretto docker git unzip

curl -fsSL https://pkg.jenkins.io/redhat-stable/jenkins.repo -o /etc/yum.repos.d/jenkins.repo
rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key
dnf install -y jenkins

systemctl enable docker
systemctl start docker
usermod -aG docker jenkins
usermod -aG docker ec2-user

KUBECTL_VERSION="$(curl -L -s https://dl.k8s.io/release/stable.txt)"
curl -LO "https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/amd64/kubectl"
install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
rm -f kubectl

systemctl enable jenkins
systemctl start jenkins
