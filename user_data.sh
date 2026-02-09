#!/bin/bash
set -e

# Update system
apt-get update -y
apt-get upgrade -y

# Install Java (required for Jenkins)
apt-get install -y openjdk-17-jdk

# Add Jenkins repository and key
curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key \
  | tee /usr/share/keyrings/jenkins-keyring.asc > /dev/null

echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] \
  https://pkg.jenkins.io/debian-stable binary/ | tee /etc/apt/sources.list.d/jenkins.list

# Update package list again
apt-get update -y

# Install Jenkins
apt-get install -y jenkins

# Start and enable Jenkins
systemctl start jenkins
systemctl enable jenkins

# Install Nginx
apt-get install -y nginx

# Start and enable Nginx
systemctl start nginx
systemctl enable nginx

# Custom web page
echo "<h1>Nginx & Jenkins installed successfully using Terraform</h1>" > /var/www/html/index.html

# -------------------------------
# Install Maven
# -------------------------------
apt-get install -y maven

# Verify Maven installation
mvn -version

# -------------------------------
# Install Trivy (Aqua Security)
# -------------------------------
# Add Trivy repo
apt-get install -y wget apt-transport-https gnupg lsb-release
wget -qO - https://aquasecurity.github.io/trivy-repo/deb/public.key | apt-key add -
echo deb https://aquasecurity.github.io/trivy-repo/deb $(lsb_release -sc) main | tee /etc/apt/sources.list.d/trivy.list

# Update and install Trivy
apt-get update -y
apt-get install -y trivy

# Initialize Trivy database (first run downloads vulnerability DB)
trivy --download-db-only

