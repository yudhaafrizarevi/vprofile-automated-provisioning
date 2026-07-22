#!/bin/bash

TOMURL="https://archive.apache.org/dist/tomcat/tomcat-10/v10.1.26/bin/apache-tomcat-10.1.26.tar.gz"

# Install packages
dnf -y install java-17-openjdk java-17-openjdk-devel
dnf -y install git wget unzip zip rsync

# Download Tomcat
cd /tmp/
wget "$TOMURL" -O tomcatbin.tar.gz

# Extract Tomcat
tar xzvf tomcatbin.tar.gz
TOMDIR="apache-tomcat-10.1.26"

# Create Tomcat user
useradd --shell /sbin/nologin tomcat

# Create Tomcat directory
mkdir -p /usr/local/tomcat

# Copy Tomcat files
rsync -avzh /tmp/$TOMDIR/ /usr/local/tomcat/

# Set ownership
chown -R tomcat:tomcat /usr/local/tomcat

# Create systemd service
cat <<EOT > /etc/systemd/system/tomcat.service
[Unit]
Description=Tomcat
After=network.target

[Service]
User=tomcat
Group=tomcat

WorkingDirectory=/usr/local/tomcat

Environment=JAVA_HOME=/usr/lib/jvm/java-17-openjdk
Environment=CATALINA_HOME=/usr/local/tomcat
Environment=CATALINA_BASE=/usr/local/tomcat
Environment=CATALINA_PID=/usr/local/tomcat/tomcat.pid

ExecStart=/usr/local/tomcat/bin/catalina.sh run
ExecStop=/usr/local/tomcat/bin/shutdown.sh

Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
EOT

# Start Tomcat
systemctl daemon-reload
systemctl enable tomcat
systemctl start tomcat

# Install Maven
cd /tmp/
wget https://archive.apache.org/dist/maven/maven-3/3.9.9/binaries/apache-maven-3.9.9-bin.zip
unzip apache-maven-3.9.9-bin.zip
cp -r apache-maven-3.9.9 /usr/local/maven3.9

export MAVEN_OPTS="-Xmx512m"

# Clone project
git clone -b local https://github.com/hkhcoder/vprofile-project.git

cd vprofile-project

# Build application
/usr/local/maven3.9/bin/mvn install

# Deploy application
systemctl stop tomcat

sleep 20

rm -rf /usr/local/tomcat/webapps/ROOT*

cp target/vprofile-v2.war /usr/local/tomcat/webapps/ROOT.war

# Start Tomcat
systemctl start tomcat

sleep 20

# Disable firewall
systemctl stop firewalld
systemctl disable firewalld

systemctl restart tomcat