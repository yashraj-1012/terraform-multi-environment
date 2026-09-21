# Terraform Multi-Environment Infrastructure

A reusable Terraform project for managing AWS infrastructure across separate **Development, Staging, and Production environments**.

The project follows a modular Terraform architecture where common infrastructure is defined once and reused across multiple environments.

---

## 🏗️ Architecture

```text
                    Terraform
                        │
                        │
              ┌─────────┴─────────┐
              │   Reusable Module │
              │      EC2 Module   │
              └─────────┬─────────┘
                        │
          ┌─────────────┼─────────────┐
          │             │             │
          ▼             ▼             ▼
       DEV          STAGING          PROD
          │             │             │
          ▼             ▼             ▼
      EC2 Server     EC2 Server     EC2 Server
      t3.micro       t3.micro       t3.micro
```
