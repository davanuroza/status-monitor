# Status Monitor

A self-hosted uptime monitor built as a DevOps portfolio project.
It periodically checks URLs and TCP ports, stores results in PostgreSQL,
serves a public status page, and sends alerts when a target goes down.

> **Status:** work in progress. Nothing below is implemented yet unless
> it is checked in the roadmap.

## Planned Features

- Periodic HTTP/TCP health checks
- Check history stored in PostgreSQL
- Public status page
- Alerts when a target is down
- Metrics and dashboards (Prometheus + Grafana + Alertmanager)

## Tech Stack

| Area | Tool |
| --- | --- |
| App | Node.js (Express) |
| Database | PostgreSQL 16 |
| Reverse proxy | Nginx |
| Containers | Docker, Docker Compose |
| CI/CD | GitHub Actions |
| Monitoring | Prometheus, Grafana, Alertmanager |
| Provisioning | Ansible, Multipass (local VM) |

## Roadmap

- [x] Stage 1: Project foundation (repo, folder structure, tooling)
- [ ] Stage 2: Application (checker, API, status page)
- [ ] Stage 3: Containerization (Docker, Compose)
- [ ] Stage 4: CI with GitHub Actions
- [ ] Stage 5: Monitoring and alerting
- [ ] Stage 6: Provisioning with Ansible

## Project Structure

```text
app/         application source code
nginx/       reverse proxy configuration
monitoring/  Prometheus, Grafana, Alertmanager configuration
ansible/     provisioning playbooks
docs/        documentation
scripts/     helper scripts
.github/     GitHub Actions workflows
```

## Getting Started

Instructions will be added as the project takes shape.

## Security

- No secrets are committed to Git. Use `.env` (ignored) based on `.env.example`.
- Containers run as non-root users.
- Service ports bind to `127.0.0.1` unless exposure is required.

## License

To be decided.
