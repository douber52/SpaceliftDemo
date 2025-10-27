# Scalr GitOps Setup Guide

This guide explains how to set up this repository with Scalr for GitOps-based infrastructure deployment.

## Prerequisites

1. A [Scalr account](https://scalr.io) (free tier available)
2. This repository on GitHub: https://github.com/douber52/SpaceliftDemo
3. Admin access to your Scalr account

## Architecture Overview

```
GitHub Repo (main branch)
    ↓
Scalr VCS Integration
    ↓
Scalr Workspace
    ↓
Terraform Plan/Apply
```

## Step 1: Create a Scalr Account

1. Go to [scalr.io](https://scalr.io)
2. Sign up for a free account
3. Create or join an account (organization)
4. Note your account URL: `https://<your-account>.scalr.io`

## Step 2: Connect GitHub Integration

### Option A: Using GitHub App (Recommended)

1. **Navigate to VCS Providers**
   - In Scalr, go to **Settings → VCS Providers**
   - Click **"Add VCS Provider"**

2. **Select GitHub**
   - Choose "GitHub" or "GitHub Enterprise" if using self-hosted
   - Click **"Connect via GitHub App"**

3. **Authorize Scalr**
   - You'll be redirected to GitHub
   - Select your account/organization
   - Choose which repositories to grant access (select "douber52/SpaceliftDemo")
   - Click **"Install & Authorize"**

4. **Complete Setup**
   - You'll be redirected back to Scalr
   - Give the integration a name (e.g., "GitHub - Personal")
   - Save the configuration

### Option B: Using OAuth

1. In Scalr, go to **Settings → VCS Providers**
2. Select "GitHub" and choose OAuth
3. Follow the OAuth flow to connect your account

## Step 3: Create an Environment (Optional but Recommended)

Environments help organize workspaces by lifecycle stage:

1. Go to **Environments**
2. Click **"Create Environment"**
3. Name it (e.g., "demo", "dev", "production")
4. Save

## Step 4: Create a Workspace

1. **Navigate to Workspaces**
   - Click **"Workspaces"** in the sidebar
   - Click **"Create Workspace"**

2. **Configure VCS Connection**
   - **Source**: Select "VCS-driven workflow"
   - **VCS Provider**: Select your GitHub integration
   - **Repository**: `douber52/SpaceliftDemo`
   - **Branch**: `main`

3. **Workspace Settings**
   - **Name**: `scalr-helloworld-demo`
   - **Environment**: Select your environment (or skip)
   - **Working Directory**: Leave blank (uses repo root)
   - **Terraform Version**: Select `1.9.0` or latest

4. **Advanced Settings** (Optional)
   - **Auto-apply**: Enable for automatic deployment after plan
   - **Auto-queue plan**: Enable to trigger on VCS changes (recommended)
   - **Speculative plans on PR**: Enable to show plans on pull requests

5. **Create Workspace**
   - Click **"Create workspace"**

## Step 5: Configure Workspace Behavior

After creating the workspace, you can customize:

1. **Triggers**
   - Go to workspace → **Settings → Triggers**
   - Configure which files trigger runs
   - Default: any `.tf` file change triggers a run

2. **Run Triggers**
   - **VCS Trigger Patterns**: `**/*.tf` (default)
   - **VCS Trigger Prefixes**: Can specify subdirectories

3. **Notifications** (Optional)
   - Configure Slack, email, or webhook notifications
   - Settings → Integrations

## Step 6: Test the Integration

### Trigger a Manual Run

1. Go to your workspace
2. Click **"Start new run"**
3. Select **"Plan and apply"** or **"Plan only"**
4. Review the plan
5. If auto-apply is disabled, click **"Apply"** to execute

### Trigger via Git Push

1. Make a change to any `.tf` file:
   ```bash
   cd /Users/rdouber/dev/SpaceliftDemo

   # Edit variables.tf
   echo '# Test change' >> variables.tf

   git add variables.tf
   git commit -m "Test Scalr GitOps trigger"
   git push
   ```

2. Watch Scalr automatically:
   - Detect the push
   - Queue a plan
   - Show results in the UI
   - Apply changes (if auto-apply enabled)

### Test Pull Request Flow

1. Create a new branch:
   ```bash
   git checkout -b test-scalr
   ```

2. Make changes and push:
   ```bash
   echo 'variable "test" { default = "scalr" }' >> variables.tf
   git add variables.tf
   git commit -m "Test Scalr PR workflow"
   git push -u origin test-scalr
   ```

3. Create a Pull Request on GitHub

4. Scalr will automatically:
   - Run a speculative plan
   - Post results as PR comments
   - Show cost estimates (if configured)
   - Run OPA policies (if configured)

## Step 7: View Outputs and State

After a successful apply:

1. **View Outputs**
   - Go to workspace → **States**
   - Click the latest state
   - View **Outputs** tab

2. **View Resources**
   - See all managed resources
   - View resource attributes

3. **Download State** (if needed)
   - Click **"Download state"**

## GitHub Actions Integration (Optional)

You can also trigger Scalr runs via GitHub Actions:

### Create Scalr API Token

1. In Scalr, go to **Profile → Tokens**
2. Click **"Create Token"**
3. Give it a name (e.g., "GitHub Actions")
4. Save the token securely

### Add GitHub Secret

```bash
gh secret set SCALR_TOKEN
# Paste your Scalr token when prompted
```

### Create Workflow

See `.github/workflows/scalr-deploy.yml` for an example workflow.

## Scalr vs Spacelift Comparison

This repository demonstrates both platforms:

| Aspect | Spacelift | Scalr |
|--------|-----------|-------|
| Config file | `.spacelift/config.yml` | UI-based |
| Auto-deploy | Configured in file | Configured in UI |
| Workflows | `.github/workflows/spacelift-*.yml` | `.github/workflows/scalr-*.yml` |
| API Auth | API Key ID + Secret | Single token |

## Best Practices

1. **Use Auto-Queue**: Enable to trigger runs on every push
2. **Enable Speculative Plans**: Show plan results on PRs
3. **Disable Auto-Apply for Prod**: Require manual approval for production
4. **Use Environments**: Organize workspaces by lifecycle stage
5. **Configure Triggers**: Only trigger on relevant file changes
6. **Set Up Notifications**: Stay informed of run results

## Troubleshooting

**Workspace not triggering?**
- Verify VCS integration is active
- Check trigger patterns match your files
- Ensure webhook is configured in GitHub repo settings
- Verify auto-queue is enabled

**Authentication errors?**
- Re-authorize the GitHub App
- Check VCS provider status in Settings
- Verify repository access in GitHub

**Plan errors?**
- Review run logs in Scalr UI
- Check Terraform version compatibility
- Verify working directory is correct

**Can't see outputs?**
- Ensure a successful apply has completed
- Check the States tab in workspace
- Outputs only appear after apply, not plan

## Next Steps

- Set up the module registry (see `SCALR_MODULE_REGISTRY.md`)
- Configure OPA policies for governance
- Set up cost estimation
- Create multiple environments (dev/staging/prod)
- Configure RBAC and team access
- Set up drift detection schedules

## Resources

- [Scalr Documentation](https://docs.scalr.io)
- [GitHub Integration Docs](https://docs.scalr.io/docs/github)
- [VCS-Driven Workflows](https://docs.scalr.io/docs/vcs)
- [Scalr vs Terraform Cloud](https://scalr.com/learning-center/terraform-cloud-alternatives-open-source-github-action/)

## Support

- Community: [Scalr Slack](https://scalr.io/slack)
- Email: support@scalr.com
- Documentation: https://docs.scalr.io
