````markdown
# 🚀 VProfile Automated Provisioning

> **Automated multi-tier infrastructure provisioning using Vagrant, VirtualBox, and Bash scripting.**

This project demonstrates the deployment of a complete **multi-tier web application infrastructure** using Infrastructure as Code principles.

The environment is fully provisioned with **Vagrant** and **VirtualBox**, consisting of five independent virtual machines responsible for web traffic management, application processing, database storage, caching, and message brokering.

The entire infrastructure can be created from scratch with a single command:

```bash
vagrant up
````

This project demonstrates how multiple services can be deployed, configured, and connected together in a reproducible infrastructure environment.

---

## 🎯 Project Objective

The objective of this project is to automate the deployment of a distributed application infrastructure while demonstrating practical DevOps and Linux system administration concepts.

Instead of manually installing and configuring each server, the infrastructure is defined as code and can be recreated consistently using:

```bash
vagrant up
```

The complete environment can also be destroyed and rebuilt at any time:

```bash
vagrant destroy -f
vagrant up
```

This approach provides a **repeatable, consistent, and automated infrastructure deployment workflow**.

---

## 🏗️ Infrastructure Architecture

```text
                              ┌──────────────┐
                              │    USERS     │
                              └──────┬───────┘
                                     │
                                     │ HTTP :80
                                     ▼
                         ┌──────────────────────┐
                         │        web01         │
                         │        NGINX          │
                         │   Reverse Proxy       │
                         │   192.168.56.11       │
                         └──────────┬───────────┘
                                    │
                                    │ HTTP :8080
                                    ▼
                         ┌──────────────────────┐
                         │        app01         │
                         │    Apache Tomcat     │
                         │   VProfile Application│
                         │   192.168.56.12       │
                         └──────────┬───────────┘
                                    │
                 ┌──────────────────┼──────────────────┐
                 │                  │                  │
                 ▼                  ▼                  ▼
        ┌────────────────┐ ┌────────────────┐ ┌────────────────┐
        │      db01      │ │      mc01      │ │      rmq01      │
        │      MySQL     │ │   Memcached    │ │    RabbitMQ    │
        │ 192.168.56.15  │ │ 192.168.56.14  │ │ 192.168.56.13  │
        └────────────────┘ └────────────────┘ └────────────────┘
```

---

## 🔄 Request Flow

```text
User
  │
  ▼
Nginx Reverse Proxy
(web01:80)
  │
  ▼
Apache Tomcat
(app01:8080)
  │
  ├──► MySQL
  │    (db01:3306)
  │
  ├──► Memcached
  │    (mc01:11211)
  │
  └──► RabbitMQ
       (rmq01:5672)
```

---

## 💡 Key Features

* Automated multi-VM infrastructure provisioning.
* Infrastructure as Code using Vagrant.
* Isolated services running on separate virtual machines.
* Private networking between infrastructure components.
* Automated service installation and configuration.
* Nginx reverse proxy implementation.
* Apache Tomcat application deployment.
* MySQL database provisioning.
* Memcached caching service.
* RabbitMQ message broker.
* Automated application build and deployment using Maven.
* Hostname management using Vagrant Hostmanager.
* Reproducible infrastructure environment.

---

## 🖥️ Infrastructure Overview

| VM      | Role               | Technology    | Operating System | Private IP      |
| ------- | ------------------ | ------------- | ---------------- | --------------- |
| `web01` | Reverse Proxy      | Nginx         | Ubuntu 22.04     | `192.168.56.11` |
| `app01` | Application Server | Apache Tomcat | CentOS 9         | `192.168.56.12` |
| `rmq01` | Message Broker     | RabbitMQ      | CentOS 9         | `192.168.56.13` |
| `mc01`  | Cache Server       | Memcached     | CentOS 9         | `192.168.56.14` |
| `db01`  | Database Server    | MySQL         | CentOS 9         | `192.168.56.15` |

All virtual machines communicate through the following private network:

```text
192.168.56.0/24
```

---

## 🛠️ Technologies & Tools

### Infrastructure

* Vagrant
* VirtualBox
* Infrastructure as Code

### Operating Systems

* Ubuntu 22.04
* CentOS 9

### Web & Application Layer

* Nginx
* Apache Tomcat
* Java
* Maven

### Data & Messaging

* MySQL
* Memcached
* RabbitMQ

### Automation & Administration

* Bash Scripting
* Git
* Linux System Administration
* systemd
* TCP/IP Networking

---

## 📁 Project Structure

```text
.
├── Vagrantfile
├── mysql.sh
├── memcache.sh
├── rabbitmq.sh
├── tomcat.sh
├── nginx.sh
├── application.properties
└── README.md
```

---

## 📜 Provisioning Components

| File                     | Responsibility                                                                |
| ------------------------ | ----------------------------------------------------------------------------- |
| `Vagrantfile`            | Defines the virtual machines, networking, hostnames, and provisioning process |
| `mysql.sh`               | Installs and configures the MySQL database server                             |
| `memcache.sh`            | Installs and configures Memcached                                             |
| `rabbitmq.sh`            | Installs and configures RabbitMQ                                              |
| `tomcat.sh`              | Installs Java, Tomcat, Maven, builds, and deploys the application             |
| `nginx.sh`               | Installs and configures Nginx as a reverse proxy                              |
| `application.properties` | Defines application service configuration                                     |
| `README.md`              | Project documentation and operational guide                                   |

---

# 🚀 Getting Started

## 📋 Prerequisites

Before running this project, make sure the following software is installed:

* [Vagrant](https://developer.hashicorp.com/vagrant)
* [VirtualBox](https://www.virtualbox.org/)
* [Git](https://git-scm.com/)

Verify the installation:

```bash
vagrant --version
```

```bash
VBoxManage --version
```

```bash
git --version
```

---

## 1️⃣ Clone the Repository

```bash
git clone https://github.com/yudhaafrizarevi/vprofile-automated-provisioning.git
```

Move into the project directory:

```bash
cd vprofile-automated-provisioning
```

---

## 2️⃣ Start the Environment

Run:

```bash
vagrant up
```

Vagrant will automatically:

1. Create the five virtual machines.
2. Configure the private network.
3. Assign hostnames and IP addresses.
4. Install the required services.
5. Configure the application environment.
6. Build and deploy the application.

The provisioning process includes:

```text
db01  → MySQL
mc01  → Memcached
rmq01 → RabbitMQ
app01 → Apache Tomcat + VProfile Application
web01 → Nginx Reverse Proxy
```

---

## 🚀 Deployment Workflow

```text
vagrant up
     │
     ▼
Create Virtual Machines
     │
     ▼
Configure Private Networking
     │
     ▼
Configure Hostnames
     │
     ▼
Install Infrastructure Services
     │
     ├──► MySQL
     ├──► Memcached
     ├──► RabbitMQ
     ├──► Apache Tomcat
     └──► Nginx
     │
     ▼
Build & Deploy Application
     │
     ▼
Application Ready
```

---

# 🖥️ Virtual Machine Management

## Check the Status of All Virtual Machines

```bash
vagrant status
```

Expected result:

```text
db01   running
mc01   running
rmq01  running
app01  running
web01  running
```

---

## Access the Virtual Machines

### Database Server

```bash
vagrant ssh db01
```

### Memcached Server

```bash
vagrant ssh mc01
```

### RabbitMQ Server

```bash
vagrant ssh rmq01
```

### Application Server

```bash
vagrant ssh app01
```

### Web Server

```bash
vagrant ssh web01
```

---

# 🔧 Service Verification

## 🗄️ MySQL

Access the database server:

```bash
vagrant ssh db01
```

Check the MySQL service:

```bash
sudo systemctl status mysqld
```

Check port `3306`:

```bash
sudo ss -tulpn | grep 3306
```

---

## ⚡ Memcached

Access the Memcached server:

```bash
vagrant ssh mc01
```

Check the service:

```bash
sudo systemctl status memcached
```

Check port `11211`:

```bash
sudo ss -tulpn | grep 11211
```

---

## 🐇 RabbitMQ

Access the RabbitMQ server:

```bash
vagrant ssh rmq01
```

Check the service:

```bash
sudo systemctl status rabbitmq-server
```

Check port `5672`:

```bash
sudo ss -tulpn | grep 5672
```

---

## ☕ Apache Tomcat

Access the application server:

```bash
vagrant ssh app01
```

Check the Tomcat service:

```bash
sudo systemctl status tomcat
```

Check port `8080`:

```bash
sudo ss -tulpn | grep 8080
```

Test the application locally:

```bash
curl http://localhost:8080
```

---

## 🌐 Nginx

Access the web server:

```bash
vagrant ssh web01
```

Check the Nginx service:

```bash
sudo systemctl status nginx
```

Test the connection to the application server:

```bash
curl http://app01:8080
```

---

# 🔗 Test Connectivity Between Services

## Test Application Server from Web Server

From `web01`:

```bash
curl http://app01:8080
```

---

## Test RabbitMQ Connectivity

From `app01`:

```bash
nc -vzw 3 rmq01 5672
```

Expected result:

```text
Connection to rmq01 5672 port [tcp/amqp] succeeded!
```

---

## Test Memcached Connectivity

From `app01`:

```bash
nc -vzw 3 mc01 11211
```

---

## Test MySQL Connectivity

From `app01`:

```bash
nc -vzw 3 db01 3306
```

---

# 🌍 Application Access

Once all services are running successfully, access the application through the Nginx reverse proxy:

```text
http://192.168.56.11
```

The complete request flow:

```text
Client
   │
   ▼
Nginx Reverse Proxy
web01:80
   │
   ▼
Apache Tomcat
app01:8080
   │
   ├──► MySQL
   │    db01:3306
   │
   ├──► Memcached
   │    mc01:11211
   │
   └──► RabbitMQ
        rmq01:5672
```

---

# 🔀 Nginx Reverse Proxy

Nginx is configured as the reverse proxy for the application.

The request flow is:

```text
Client
   │
   ▼
web01:80
   │
   ▼
app01:8080
```

Nginx receives incoming HTTP requests and forwards them to the Apache Tomcat application server.

This separates the public-facing web layer from the application layer.

---

# 🌐 Network Configuration

The Vagrant environment uses the following private network:

```text
192.168.56.0/24
```

| Hostname | IP Address      |
| -------- | --------------- |
| `web01`  | `192.168.56.11` |
| `app01`  | `192.168.56.12` |
| `rmq01`  | `192.168.56.13` |
| `mc01`   | `192.168.56.14` |
| `db01`   | `192.168.56.15` |

Hostnames are managed using Vagrant Hostmanager.

Example:

```text
192.168.56.11 web01
192.168.56.12 app01
192.168.56.13 rmq01
192.168.56.14 mc01
192.168.56.15 db01
```

---

# 🧰 Useful Vagrant Commands

## Start All Virtual Machines

```bash
vagrant up
```

---

## Start a Specific Virtual Machine

```bash
vagrant up app01
```

---

## Check VM Status

```bash
vagrant status
```

---

## SSH into a VM

```bash
vagrant ssh app01
```

---

## Re-run Provisioning for All VMs

```bash
vagrant provision
```

---

## Re-run Provisioning for a Specific VM

```bash
vagrant provision app01
```

---

## Reload a VM

```bash
vagrant reload app01
```

---

## Reload and Re-run Provisioning

```bash
vagrant reload app01 --provision
```

---

## Stop All Virtual Machines

```bash
vagrant halt
```

---

## Destroy All Virtual Machines

```bash
vagrant destroy -f
```

---

## Rebuild the Entire Environment

```bash
vagrant destroy -f
vagrant up
```

---

# 🔍 Troubleshooting

## Check the Status of All VMs

```bash
vagrant status
```

---

## Check Tomcat Logs

```bash
sudo journalctl -u tomcat -n 50 --no-pager
```

---

## Check Nginx Logs

```bash
sudo tail -f /var/log/nginx/error.log
```

---

## Check RabbitMQ Logs

```bash
sudo journalctl -u rabbitmq-server -n 50 --no-pager
```

---

## Check MySQL Logs

```bash
sudo journalctl -u mysqld -n 50 --no-pager
```

---

## Check Memcached Logs

```bash
sudo journalctl -u memcached -n 50 --no-pager
```

---

## Check Listening Ports

```bash
sudo ss -tulpn
```

---

## Test Hostname Resolution

```bash
getent hosts web01
```

```bash
getent hosts app01
```

```bash
getent hosts db01
```

```bash
getent hosts mc01
```

```bash
getent hosts rmq01
```

---

# 🔐 Security Considerations

This project is intended for educational and portfolio purposes.

For production environments:

* Do not use default passwords.
* Do not commit sensitive credentials to public repositories.
* Use environment variables or a secret management system.
* Restrict network access using firewall rules.
* Use encrypted connections where appropriate.
* Apply the principle of least privilege.
* Use production-ready database and application configurations.

> ⚠️ **Important:** Make sure sensitive passwords and credentials are not exposed in public repositories.

---

# 🎓 Learning Objectives

This project demonstrates:

* Multi-VM infrastructure provisioning with Vagrant.
* Infrastructure as Code principles.
* Linux system administration.
* Network configuration between virtual machines.
* Nginx reverse proxy configuration.
* Apache Tomcat application deployment.
* MySQL database provisioning.
* Memcached configuration.
* RabbitMQ configuration.
* Automated application deployment using Maven.
* Service management using `systemctl`.
* Basic DevOps workflow automation.
* Troubleshooting Linux services and networking.
* Reproducible infrastructure deployment.

---

# 📈 Skills Demonstrated

## Infrastructure & DevOps

* Infrastructure as Code
* Automated provisioning
* Multi-VM environment design
* Reproducible infrastructure deployment
* Service orchestration fundamentals

## Linux Administration

* Package management
* Service management with `systemctl`
* Log analysis
* Network troubleshooting
* Port verification
* Hostname resolution

## Networking

* Private network configuration
* Inter-server communication
* Reverse proxy architecture
* TCP port verification
* Service connectivity testing

## Application Deployment

* Java application deployment
* Apache Tomcat configuration
* Maven build automation
* Nginx reverse proxy configuration

---

# 👨‍💻 Author

## Yudha Afriza Revi

DevOps and Cloud Infrastructure enthusiast focused on:

* Linux System Administration
* Infrastructure as Code
* Automation
* Virtualization
* Networking
* Application Deployment

🔗 GitHub:

https://github.com/yudhaafrizarevi

---

# 📄 License

This project is intended for educational and portfolio purposes.

```
```
