#!/bin/bash

dnf update -y

dnf install epel-release -y

dnf install wget -y

dnf -y install centos-release-rabbitmq-38

dnf --enablerepo=centos-rabbitmq-38 -y install rabbitmq-server

systemctl enable --now rabbitmq-server

# Configure RabbitMQ user access
echo "[{rabbit, [{loopback_users, []}]}]." > /etc/rabbitmq/rabbitmq.config

# Create RabbitMQ user
rabbitmqctl add_user test test

rabbitmqctl set_user_tags test administrator

rabbitmqctl set_permissions -p / test ".*" ".*" ".*"

# Firewall
systemctl start firewalld
systemctl enable firewalld

firewall-cmd --permanent --add-port=5672/tcp
firewall-cmd --reload

# Restart RabbitMQ
systemctl restart rabbitmq-server

# Show status
systemctl status rabbitmq-server