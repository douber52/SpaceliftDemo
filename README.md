# GitOps Hello World Demo - Spacelift & Scalr

This is a demonstration of using [Spacelift](https://spacelift.io) and [Scalr](https://scalr.io) with GitHub for GitOps-based infrastructure deployment.

## What This Demo Shows

- Integration between GitHub and both Spacelift and Scalr
- Automatic infrastructure deployment via GitOps
- Basic Terraform stack management
- Platform-specific configurations for both Spacelift and Scalr
- Module registry setup for both platforms

## Project Structure

```
.
├── .github/
│   └── workflows/
│       ├── spacelift-deploy.yml    # GitHub Actions workflow (Spacelift - spacectl)
│       ├── spacelift-simple.yml    # GitHub Actions workflow (Spacelift - simple)
│       └── scalr-deploy.yml        # GitHub Actions workflow (Scalr)
├── .spacelift/
│   └── config.yml                  # Spacelift stack configuration
├── .scalr/
│   └── README.md                   # Scalr configuration info
├── main.tf                         # Main Terraform configuration
├── variables.tf                    # Input variables
├── outputs.tf                      # Output values
├── README.md                       # This file
├── SCALR_SETUP.md                  # Scalr setup guide
└── SCALR_MODULE_REGISTRY.md        # Scalr module registry guide
```

## What Gets Deployed

This demo creates:
- A random pet name (demonstrating resource creation)
- A null resource with a local provisioner
- Several outputs showing deployment information

## Choose Your Platform

This repository supports both Spacelift and Scalr. Choose the one that fits your needs:

| Feature | Spacelift | Scalr |
|---------|-----------|-------|
| **Pricing** | Usage-based | Seat-based (free tier) |
| **Configuration** | Config file (`.spacelift/config.yml`) | UI-based |
| **Module Registry** | Public + Private | Private only |
| **Best For** | Teams wanting code-as-config | Teams preferring UI management |
| **Setup Guide** | See below | [SCALR_SETUP.md](./SCALR_SETUP.md) |

**Quick Start:**
- **For Spacelift**: Continue reading below
- **For Scalr**: See [SCALR_SETUP.md](./SCALR_SETUP.md)
- **For Both**: Follow both guides to compare!

---

## Spacelift Setup Instructions

### Prerequisites

1. A [Spacelift account](https://spacelift.io) (free trial available)
2. A GitHub account
3. This repository pushed to GitHub (already done: https://github.com/douber52/SpaceliftDemo)

### Step 1: Configure Spacelift

1. **Log into Spacelift**
   - Go to [app.spacelift.io](https://app.spacelift.io)
   - Sign in or create an account

2. **Connect GitHub Integration**
   - Navigate to Settings → Source Control
   - Click "Add Integration" and select GitHub
   - Follow the OAuth flow to authorize Spacelift
   - Install the Spacelift GitHub App on your account/organization

3. **Create a Stack**
   - Click "Stacks" in the sidebar
   - Click "Create Stack"
   - Select your GitHub repository
   - Configure the stack:
     - **Name**: `spacelift-helloworld-demo`
     - **Project Root**: `/` (or leave as default)
     - **Branch**: `main`
     - **Provider**: Terraform
   - Enable "Autodeploy" to automatically apply changes

4. **Configure Stack Settings** (Optional)
   - Set environment variables if needed
   - Configure notifications
   - Set up policies (optional for this demo)

### Step 2: Trigger a Deployment

Once the stack is created, Spacelift will automatically:
1. Detect the configuration in your repository
2. Run `terraform plan`
3. If autodeploy is enabled, automatically run `terraform apply`

You can also manually trigger runs:
- Navigate to your stack in Spacelift
- Click "Trigger" → "Track and Deploy"

## How GitOps Works Here

1. You push code changes to GitHub
2. GitHub webhook notifies Spacelift
3. Spacelift automatically:
   - Clones your repository
   - Runs terraform plan
   - Shows the plan for review
   - Applies changes (if autodeploy is enabled or after approval)

## GitHub Actions Integration

This demo includes two GitHub Actions workflows for triggering Spacelift deployments:

### Option 1: Simple Workflow (Recommended for beginners)

The `spacelift-simple.yml` workflow uses the Cloud Posse action for straightforward deployments.

### Option 2: Advanced Workflow

The `spacelift-deploy.yml` workflow uses spacectl CLI for more control and flexibility.

### Setting Up GitHub Actions

1. **Create Spacelift API Keys**
   - Log into Spacelift at [app.spacelift.io](https://app.spacelift.io)
   - Navigate to Settings → API Keys
   - Click "Create API Key"
   - Give it a name (e.g., "GitHub Actions")
   - Save the **API Key ID** and **API Key Secret**

2. **Add GitHub Secrets**
   - Go to your GitHub repository
   - Navigate to Settings → Secrets and variables → Actions
   - Click "New repository secret"
   - Add these secrets:
     - `SPACELIFT_API_KEY_ID`: Your Spacelift API Key ID
     - `SPACELIFT_API_KEY_SECRET`: Your Spacelift API Key Secret
     - `SPACELIFT_API_KEY_ENDPOINT` (optional): Your Spacelift endpoint (defaults to `https://YOUR_ORG.app.spacelift.io`)

3. **Update Stack Name**
   - In both workflow files, update the stack name to match your Spacelift stack name
   - Default is `spacelift-helloworld-demo`

4. **Choose Your Workflow**
   - **For simplicity**: Keep `spacelift-simple.yml` and delete `spacelift-deploy.yml`
   - **For more control**: Keep `spacelift-deploy.yml` and delete `spacelift-simple.yml`
   - Or keep both and disable one in the GitHub Actions UI

### How It Works

**Automatic Triggers:**
- Push to `main` branch → Triggers deployment
- Pull request to `main` → Triggers preview (plan only)

**Manual Triggers:**
- Go to Actions tab in GitHub
- Select the workflow
- Click "Run workflow"

### Benefits of GitHub Actions Integration

- **CI/CD Pipeline**: Run tests, linting, and validation before Spacelift deployment
- **Custom Logic**: Add approval gates, notifications, or custom scripts
- **Multi-Stack**: Trigger multiple Spacelift stacks from a single repository
- **Flexibility**: Combine with other GitHub Actions for a complete pipeline

## Making Changes

Try modifying the code to see GitOps in action:

1. Edit `variables.tf` to change the default environment:
   ```hcl
   default = "production"
   ```

2. Commit and push:
   ```bash
   git add variables.tf
   git commit -m "Update environment to production"
   git push
   ```

3. Watch Spacelift automatically detect and deploy the change!

## Viewing Outputs

After deployment, you can see outputs in:
- The Spacelift UI (Stack → Resources → Outputs)
- The run logs
- Via the Spacelift API

## Spacelift Configuration

The `.spacelift/config.yml` file configures:
- Terraform version
- Autodeploy settings
- Environment variables
- Before/after hooks for additional commands

## Next Steps (Spacelift)

To enhance this demo:
- Add Spacelift policies for compliance
- Set up approval flows for production
- Configure notifications (Slack, email, etc.)
- Add context variables for sensitive data
- Create multiple stacks for different environments
- Implement drift detection

---

## Scalr Setup

Want to try Scalr instead of (or in addition to) Spacelift? This repository also supports Scalr!

### Quick Start with Scalr

1. **Create a Scalr account** at [scalr.io](https://scalr.io)
2. **Follow the detailed guide**: See [SCALR_SETUP.md](./SCALR_SETUP.md)
3. **Connect GitHub**: Use the GitHub App integration
4. **Create a workspace**: Point it to this repository
5. **Enable auto-queue**: Trigger runs on every push

### Key Differences

- **Configuration**: Scalr uses UI-based setup instead of `.scalr/config.yml`
- **Workflows**: VCS-driven workspaces with auto-queue
- **Free Tier**: Generous free tier with full features
- **Module Registry**: Private-only module registry

### Module Registry

To publish modules to Scalr's registry:
- See [SCALR_MODULE_REGISTRY.md](./SCALR_MODULE_REGISTRY.md)
- Use the existing `terraform-random-name` module
- Configure via UI in Modules → Registry

### GitHub Actions for Scalr

This repo includes a Scalr GitHub Actions workflow:
- `.github/workflows/scalr-deploy.yml`
- Requires `SCALR_TOKEN` and `SCALR_WORKSPACE_ID` secrets
- Triggers runs via Scalr API

---

## Resources

### Spacelift
- [Spacelift Documentation](https://docs.spacelift.io)
- [Spacelift GitHub Integration](https://docs.spacelift.io/integrations/source-control/github)

### Scalr
- [Scalr Documentation](https://docs.scalr.io)
- [Scalr GitHub Integration](https://docs.scalr.io/docs/github)
- [Scalr Module Registry](https://docs.scalr.io/docs/private-module-registry)

### General
- [Terraform Documentation](https://www.terraform.io/docs)
- [GitOps Principles](https://www.gitops.tech/)

## Troubleshooting

**Stack not triggering?**
- Check that the GitHub integration is properly configured
- Verify webhook delivery in GitHub repo settings
- Ensure the branch name matches in your stack settings

**Permission errors?**
- Verify Spacelift has access to your repository
- Check that required cloud provider credentials are configured

**Plan errors?**
- Review the run logs in Spacelift
- Verify Terraform syntax locally with `terraform validate`

**GitHub Actions failing?**
- Verify all secrets are correctly set in GitHub repository settings
- Check that the API key has the correct permissions in Spacelift
- Ensure the stack name in the workflow matches your Spacelift stack name
- Review the Actions logs in GitHub for specific error messages

**Spacectl authentication errors?**
- Double-check `SPACELIFT_API_KEY_ID` and `SPACELIFT_API_KEY_SECRET` values
- Verify the API key hasn't expired in Spacelift
- Ensure the `SPACELIFT_API_KEY_ENDPOINT` matches your Spacelift organization URL
