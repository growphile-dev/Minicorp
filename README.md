# MiniCorp Server Rebuild — Linux Infrastructure Project

## Overview
A complete multi-service Linux server rebuild from scratch — hands-on practice for Linux administration, cloud engineering, and DevOps roles.

## Architecture

- **Web Server**: nginx (reverse proxy + static files)
- **Application**: Python Flask API (gunicorn)
- **Database**: PostgreSQL 17
- **Security**: SSH keys, UFW firewall, fail2ban
- **Monitoring**: Custom bash scripts with cron automation
- **Backups**: Automated daily database dumps

## Services

| Service | Port | Status Command |
|---------|------|----------------|
| nginx | 80 | sudo systemctl status nginx |
| PostgreSQL | 5432 | sudo systemctl status postgresql |
| Flask API | 5000 | sudo systemctl status minicorp-api |

## API Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| / | GET | Service status |
| /employees | GET | List all employees |
| /health | GET | Health check |

## Automation

| Task | Schedule | Script |
|------|----------|--------|
| System monitoring | Every 15 min | system_monitor.sh |
| Service health check | Every 5 min | watch_services.sh |
| Database backup | Daily at 2 AM | backup.sh |

## Quick Commands

Check all services: ~/minicorp-rebuild/scripts/watch_services.sh
Generate system report: ~/minicorp-rebuild/scripts/system_monitor.sh
Manual backup: ~/minicorp-rebuild/scripts/backup.sh
View logs: tail -f ~/minicorp-rebuild/logs/services.log

## Security Measures

- SSH key-based authentication only
- Root login disabled
- UFW firewall (ports 22, 80 only)
- fail2ban for brute-force protection
- PostgreSQL authentication: md5 (password-based)

## Skills Demonstrated

- Linux user management and permissions
- SSH security hardening
- Firewall configuration (UFW)
- PostgreSQL administration
- Python Flask API development
- nginx reverse proxy configuration
- systemd service management
- Bash scripting for automation
- cron job scheduling
- Log analysis and troubleshooting
- Git version control

## Project Structure

minicorp-rebuild/
 api/
   app.py
   requirements.txt
   venv/
 scripts/
   system_monitor.sh
   watch_services.sh
   backup.sh
 logs/
 backups/
 .gitignore
 README.md
