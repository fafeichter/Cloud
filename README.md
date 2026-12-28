<div align="center">

[![Secret scan](https://img.shields.io/github/actions/workflow/status/fafeichter/Cloud/secret-scan.yml?branch=main&style=flat&logo=githubactions&logoColor=white&label=secret%20scan)](https://github.com/fafeichter/Cloud/actions/workflows/secret-scan.yml)
[![Last Commit](https://img.shields.io/github/last-commit/fafeichter/Cloud?style=flat)](https://github.com/fafeichter/Cloud/commits)
[![Issues](https://img.shields.io/github/issues/fafeichter/Cloud?style=flat)](https://github.com/fafeichter/Cloud/issues)
![GitHub repo size](https://img.shields.io/github/repo-size/fafeichter/Cloud?style=flat)

![Containers run with Docker](https://img.shields.io/badge/Containers-Docker-2496ED?style=flat&logo=docker&logoColor=white)
![Operating system is Debian](https://img.shields.io/badge/OS-Debian-A81D33?style=flat&logo=debian&logoColor=white)
[![Secrets managed by HashiCorp Vault](https://img.shields.io/badge/Secrets-HashiCorp%20Vault-FFEC6E?style=flat&logo=vault&logoColor=white)](docker/vault/README.md)

[![Runs on DigitalOcean](https://img.shields.io/badge/Runs%20on-DigitalOcean-0080FF?style=flat&logo=digitalocean&logoColor=white)](https://m.do.co/c/bba86a237327)

[Intro](#cloud) •
[Repository Structure](#-repository-structure) •
[Service Status](#-service-status) •
[Security](#-security) •
[License](#-license)

</div>

# Cloud

Configurations for all the self-hosted services on my DigitalOcean Droplet.

---

## 🧩 Repository Structure

```text
Cloud/
├── docker/      Services that run in containers, one folder per service
├── native/      Configs of the services that run directly on the server, e.g. Apache and Postfix
├── scripts/     Deployments, health checks, certificate renewal, reminders and symlinks
└── bash/        Shell config of the server
```

---

## 🚦 Service Status

| Service                                                                                                  | Status                                                                                                                                                                                                                                                 |
|----------------------------------------------------------------------------------------------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| phpMyAdmin - [database.fabian-feichter.at](https://database.fabian-feichter.at)                          | [![Status of phpMyAdmin](https://img.shields.io/website?url=https%3A%2F%2Fdatabase.fabian-feichter.at&up_message=online&down_message=offline&style=flat&label=status)](https://database.fabian-feichter.at)                                            |
| PostfixAdmin - [mta.fabian-feichter.at](https://mta.fabian-feichter.at)                                  | [![Status of PostfixAdmin](https://img.shields.io/website?url=https%3A%2F%2Fmta.fabian-feichter.at&up_message=online&down_message=offline&style=flat&label=status)](https://mta.fabian-feichter.at)                                                    |
| Nextcloud - [cloud.fabian-feichter.at](https://cloud.fabian-feichter.at)                                 | [![Status of Nextcloud](https://img.shields.io/website?url=https%3A%2F%2Fcloud.fabian-feichter.at&up_message=online&down_message=offline&style=flat&label=status)](https://cloud.fabian-feichter.at)                                                   |
| Docker Registry - [registry.fabian-feichter.at](https://registry.fabian-feichter.at)                     | [![Status of Docker Registry](https://img.shields.io/website?url=https%3A%2F%2Fregistry.fabian-feichter.at%2F&up_message=online&down_message=offline&style=flat&label=status)](https://registry.fabian-feichter.at)                                    |
| Pi-hole - [dns.fabian-feichter.at](https://dns.fabian-feichter.at/admin/)                                | [![Status of Pi-hole](https://img.shields.io/website?url=https%3A%2F%2Fdns.fabian-feichter.at%2Fadmin%2F&up_message=online&down_message=offline&style=flat&label=status)](https://dns.fabian-feichter.at/admin/)                                       |
| Keycloak - [iam.fabian-feichter.at](https://iam.fabian-feichter.at)                                      | [![Status of Keycloak](https://img.shields.io/website?url=https%3A%2F%2Fiam.fabian-feichter.at&up_message=online&down_message=offline&style=flat&label=status)](https://iam.fabian-feichter.at)                                                        |
| Vault - [secrets.fabian-feichter.at](https://secrets.fabian-feichter.at/ui/)                             | [![Status of Vault](https://img.shields.io/website?url=https%3A%2F%2Fsecrets.fabian-feichter.at%2Fv1%2Fsys%2Fhealth&up_message=online&down_message=offline&style=flat&label=status)](https://secrets.fabian-feichter.at/ui/)                           |
| Money Manager 2 - [money2.fabian-feichter.at](https://money2.fabian-feichter.at)                         | [![Status of Money Manager](https://img.shields.io/website?url=https%3A%2F%2Fmoney2.fabian-feichter.at%2Factuator%2Fhealth&up_message=online&down_message=offline&style=flat&label=status)](https://money2.fabian-feichter.at)                         |
| AAU Food - [food.fabian-feichter.at](https://food.fabian-feichter.at)                                    | [![Status of Food](https://img.shields.io/website?url=https%3A%2F%2Ffood.fabian-feichter.at&up_message=online&down_message=offline&style=flat&label=status)](https://food.fabian-feichter.at)                                                          |
| Reparieren Statt Wegwerfen - [reparieren-statt-wegwerfen.at](https://reparieren-statt-wegwerfen.at)      | [![Status of Reparieren statt Wegwerfen](https://img.shields.io/website?url=https%3A%2F%2Freparieren-statt-wegwerfen.at&up_message=online&down_message=offline&style=flat&label=status)](https://reparieren-statt-wegwerfen.at)                        |
| Reparieren Statt Wegwerfen - Backoffice - [office.fabian-feichter.at](https://office.fabian-feichter.at) | [![Status of Reparieren statt Wegwerfen Backoffice](https://img.shields.io/website?url=https%3A%2F%2Foffice.fabian-feichter.at%2Factuator%2Fhealth&up_message=online&down_message=offline&style=flat&label=status)](https://office.fabian-feichter.at) |

---

## 🔒 Security

Please do not report security vulnerabilities through public GitHub issues.
See the [`SECURITY.md`](SECURITY.md) file for details on how to report them.

---

## 📄 License

This project is licensed under the terms of the open-source license included in the repository.
See the [`LICENSE`](LICENSE) file for details.