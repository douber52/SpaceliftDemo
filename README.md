# Spacelift GitOps Hello World Demo

This is a simple demonstration of using [Spacelift](https://spacelift.io) with GitHub for GitOps-based infrastructure deployment.

## What This Demo Shows

- Integration between GitHub and Spacelift
- Automatic infrastructure deployment via GitOps
- Basic Terraform stack management
- Spacelift stack configuration

## Project Structure

```
.
├── main.tf              # Main Terraform configuration
├── variables.tf         # Input variables
├── outputs.tf           # Output values
├── .spacelift/
│   └── config.yml      # Spacelift stack configuration
└── README.md           # This file
```

## What Gets Deployed

This demo creates:
- A random pet name (demonstrating resource creation)
- A null resource with a local provisioner
- Several outputs showing deployment information

## Setup Instructions

### Prerequisites

1. A [Spacelift account](https://spacelift.io) (free trial available)
2. A GitHub account
3. This repository pushed to GitHub

### Step 1: Push to GitHub

```bash
# Initialize git (if not already done)
git init
git add .
git commit -m "Initial commit: Spacelift GitOps demo"

# Create a new repository on GitHub, then:
git remote add origin https://github.com/YOUR_USERNAME/SpaceliftDemo.git
git branch -M main
git push -u origin main
```

### Step 2: Configure Spacelift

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

### Step 3: Trigger a Deployment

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

## Next Steps

To enhance this demo:
- Add Spacelift policies for compliance
- Set up approval flows for production
- Configure notifications (Slack, email, etc.)
- Add context variables for sensitive data
- Create multiple stacks for different environments
- Implement drift detection

## Resources

- [Spacelift Documentation](https://docs.spacelift.io)
- [Spacelift GitHub Integration](https://docs.spacelift.io/integrations/source-control/github)
- [Terraform Documentation](https://www.terraform.io/docs)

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
