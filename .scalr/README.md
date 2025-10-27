# Scalr Configuration

This directory contains Scalr-specific configuration and documentation for the GitOps demo.

## About Scalr

Scalr is a Terraform automation and collaboration platform that provides:
- GitOps workflows with VCS integration
- Private module and provider registries
- Policy as Code with OPA
- Cost estimation
- RBAC and governance
- State management

## Key Differences from Spacelift

| Feature | Spacelift | Scalr |
|---------|-----------|-------|
| Configuration | `.spacelift/config.yml` | UI/Terraform provider |
| Workflow Style | Native GitOps | VCS-driven workspaces |
| Module Registry | Public/Private | Private only |
| Pricing | Usage-based | Seat-based (free tier) |
| Authentication | API Keys | OIDC/API Keys |

## Setup Instructions

See `SCALR_SETUP.md` in the root directory for detailed setup instructions.

## Workspace Configuration

Scalr workspaces are typically configured through:
1. The Scalr UI (recommended for getting started)
2. The Scalr Terraform provider (for infrastructure as code)
3. The Scalr API

This demo uses UI-based configuration for simplicity.
