# VProfile Automated Provisioning

Automated multi-VM infrastructure provisioning for the VProfile application using **Vagrant** and **VirtualBox**.

This project provisions a complete multi-tier application environment with separate virtual machines for the database, cache, message broker, application server, and web server.

---

## Architecture

```text
                              Users
                                |
                                v
                       +----------------+
                       |     web01      |
                       |      Nginx     |
                       | 192.168.56.11  |
                       +--------+-------+
                                |
                                | HTTP :80
                                v
                       +----------------+
                       |     app01      |
                       | Apache Tomcat  |
                       | 192.168.56.12  |
                       +--------+-------+
                                |
             +------------------+------------------+
             |                  |                 |
             v                  v                 v
      +-------------+    +-------------+   +-------------+
      |    db01     |    |    mc01     |   |    rmq01    |
      |    MySQL    |    |  Memcached  |   |  RabbitMQ   |
      |192.168.56.15|    |192.168.56.14|   |192.168.56.13|
      +-------------+    +-------------+   +-------------+
```

---

## Overview

The infrastructure consists of five virtual machines:

| VM | Role | Operating System | Private IP |
|---|---|---|---|
| `web01` | Nginx Reverse Proxy | Ubuntu 22.04 | `192.168.56.11` |
| `app01` | Apache Tomcat Application Server | CentOS 9 | `192.168.56.12` |
| `rmq01` | RabbitMQ Message Broker | CentOS 9 | `192.168.56.13` |
| `mc01` | Memcached Cache Server | CentOS 9 | `192.168.56.14` |
| `db01` | MySQL Database Server | CentOS 9 | `192.168.56.15` |

All virtual machines communicate through the private network:

```text
192.168.56.0/24
```

---

## Technologies

- Vagrant
- VirtualBox
- Nginx
- Apache Tomcat
- MySQL
- Memcached
- RabbitMQ
- Java
- Maven
- Bash
- Git

---

## Project Structure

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

### Provisioning Scripts

| File | Description |
|---|---|
| `Vagrantfile` | Defines and configures all virtual machines |
| `mysql.sh` | Installs and configures the MySQL database server |
| `memcache.sh` | Installs and configures Memcached |
| `rabbitmq.sh` | Installs and configures RabbitMQ |
| `tomcat.sh` | Installs Java, Tomcat, Maven, builds, and deploys the application |
| `nginx.sh` | Installs and configures Nginx as a reverse proxy |
| `application.properties` | Application configuration file |

---

## Prerequisites

Before running this project, make sure the following software is installed:

- [Vagrant](https://developer.hashicorp.com/vagrant)
- [VirtualBox](https://www.virtualbox.org/)
- [Git](https://git-scm.com/)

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

## Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/yudhaafrizarevi/vprofile-automated-provisioning.git
```

Move into the project directory:

```bash
cd vprofile-automated-provisioning
```

> Replace the repository URL above with your actual GitHub repository URL if necessary.

---

### 2. Start the Environment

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
6. Deploy the VProfile application.

The provisioning process includes:

```text
db01  → MySQL
mc01  → Memcached
rmq01 → RabbitMQ
app01 → Apache Tomcat + VProfile Application
web01 → Nginx Reverse Proxy
```

---

## Verify the Virtual Machines

Check the status of all virtual machines:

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

## Service Verification

### MySQL

```bash
vagrant ssh db01
```

```bash
sudo systemctl status mysqld
```

---

### Memcached

```bash
vagrant ssh mc01
```

```bash
sudo systemctl status memcached
```

Check the listening port:

```bash
sudo ss -tulpn | grep 11211
```

---

### RabbitMQ

```bash
vagrant ssh rmq01
```

```bash
sudo systemctl status rabbitmq-server
```

Check the listening port:

```bash
sudo ss -tulpn | grep 5672
```

---

### Apache Tomcat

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

Test the application:

```bash
curl http://localhost:8080
```

---

### Nginx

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

## Test Connectivity Between Services

### Test Application Server from Web Server

From `web01`:

```bash
curl http://app01:8080
```

---

### Test RabbitMQ Connectivity

From `app01`:

```bash
nc -vzw 3 rmq01 5672
```

Expected result:

```text
Connection to rmq01 5672 port [tcp/amqp] succeeded!
```

---

### Test Memcached Connectivity

From `app01`:

```bash
nc -vzw 3 mc01 11211
```

---

### Test MySQL Connectivity

From `app01`:

```bash
nc -vzw 3 db01 3306
```

---

## Application Access

Once all services are running, access the application through the Nginx server:

```text
http://192.168.56.11
```

The request flow is:

```text
Client
   |
   v
Nginx (web01:80)
   |
   v
Tomcat (app01:8080)
   |
   +------------------+
   |                  |
   v                  v
MySQL           Memcached
(db01)           (mc01)

   |
   v
RabbitMQ
(rmq01)
```

---

## Nginx Reverse Proxy

Nginx is configured as a reverse proxy.

The request flow is:

```text
Client
   |
   v
web01:80
   |
   v
app01:8080
```

Nginx forwards incoming HTTP requests to the Tomcat application server running on `app01`.

---

## Network Configuration

The Vagrant environment uses a private network:

```text
192.168.56.0/24
```

| Hostname | IP Address |
|---|---|
| `web01` | `192.168.56.11` |
| `app01` | `192.168.56.12` |
| `rmq01` | `192.168.56.13` |
| `mc01` | `192.168.56.14` |
| `db01` | `192.168.56.15` |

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

## Useful Vagrant Commands

### Start All Virtual Machines

```bash
vagrant up
```

### Start a Specific Virtual Machine

```bash
vagrant up app01
```

### Check VM Status

```bash
vagrant status
```

### SSH into a VM

```bash
vagrant ssh app01
```

### Re-run Provisioning for All VMs

```bash
vagrant provision
```

### Re-run Provisioning for a Specific VM

```bash
vagrant provision app01
```

### Reload a VM

```bash
vagrant reload app01
```

### Reload and Re-run Provisioning

```bash
vagrant reload app01 --provision
```

### Stop All Virtual Machines

```bash
vagrant halt
```

### Destroy All Virtual Machines

```bash
vagrant destroy -f
```

### Rebuild the Entire Environment

```bash
vagrant destroy -f
vagrant up
```

---

## Infrastructure as Code

This project demonstrates the Infrastructure as Code concept.

Instead of manually installing and configuring every service, the entire environment can be provisioned using:

```bash
vagrant up
```

The environment can also be recreated using:

```bash
vagrant destroy -f
vagrant up
```

This provides a consistent and repeatable infrastructure setup.

---

## Troubleshooting

### Check the Status of All VMs

```bash
vagrant status
```

---

### Check Tomcat Logs

```bash
sudo journalctl -u tomcat -n 50 --no-pager
```

---

### Check Nginx Logs

```bash
sudo tail -f /var/log/nginx/error.log
```

---

### Check RabbitMQ Logs

```bash
sudo journalctl -u rabbitmq-server -n 50 --no-pager
```

---

### Check MySQL Logs

```bash
sudo journalctl -u mysqld -n 50 --no-pager
```

---

### Check Listening Ports

```bash
sudo ss -tulpn
```

---

### Test Hostname Resolution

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

## Security Notes

This project is intended for learning and development purposes.

For production environments:

- Do not use default passwords.
- Do not commit sensitive credentials to public repositories.
- Use environment variables or a secret management system.
- Restrict network access using firewall rules.
- Use encrypted connections where appropriate.
- Use production-ready database and application configurations.

> Make sure sensitive passwords and credentials are not exposed in public repositories.

---

## Learning Objectives

This project demonstrates:

- Multi-VM infrastructure provisioning with Vagrant.
- Infrastructure as Code principles.
- Linux system administration.
- Network configuration between virtual machines.
- Nginx reverse proxy configuration.
- Apache Tomcat application deployment.
- MySQL database provisioning.
- Memcached configuration.
- RabbitMQ configuration.
- Automated application deployment using Maven.
- Service management using `systemctl`.
- Basic DevOps workflow automation.

---

## Author

**Yudha Afriza Revi**

GitHub: [@yudhaafrizarevi](https://github.com/yudhaafrizarevi)

---

## License

This project is intended for educational and portfolio purposes.
