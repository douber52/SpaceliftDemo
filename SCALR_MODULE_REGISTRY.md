# Publishing Modules to Scalr Registry

This guide explains how to publish the terraform-random-name module to Scalr's private module registry.

## Prerequisites

1. Scalr account with admin access
2. Module repository on GitHub: https://github.com/douber52/terraform-random-name
3. Module must have at least one git tag (v1.0.0 already created)
4. GitHub VCS integration set up in Scalr

## About Scalr Module Registry

- **Private only**: Modules are only accessible within your Scalr account
- **Free tier included**: Available on all plans including free
- **Namespace-based**: Organize modules with custom namespaces
- **Tag-driven versioning**: Versions are published from git tags
- **Flexible structure**: Supports mono-repos, single modules, submodules

## Step 1: Create a Module Namespace (Optional)

Namespaces help organize your modules:

1. **Navigate to Module Registry**
   - In Scalr, go to **Modules → Registry**
   - Click **"Namespaces"**

2. **Create Namespace**
   - Click **"Create Namespace"**
   - **Name**: `douber52` or your preferred namespace
   - **Description**: "Personal modules"
   - Click **"Create"**

3. **Set Permissions** (Optional)
   - Control which environments can access this namespace
   - By default, accessible to entire account

## Step 2: Publish the Module

1. **Navigate to Module Registry**
   - Go to **Modules → Registry**
   - Click **"Publish Module"**

2. **Select VCS Provider**
   - Choose your GitHub VCS integration
   - Click **"Continue"**

3. **Select Repository**
   - Find and select: `douber52/terraform-random-name`
   - Click **"Continue"**

4. **Configure Module**
   - **Module Name**: Auto-detected as `name`
   - **Provider**: Auto-detected as `random`
   - **Namespace**: Select your namespace (e.g., `douber52`)
   - **Description**: "Generate random, human-readable names"
   - Click **"Publish"**

5. **Verify Publication**
   - Scalr will scan for git tags
   - Version `1.0.0` should appear automatically
   - Module source: `<account>.scalr.io/douber52/name/random`

## Step 3: Use the Module

Once published, use it in any Scalr workspace:

```hcl
terraform {
  required_providers {
    # ... other providers
  }
}

module "random_name" {
  source  = "app.scalr.io/<account>/douber52/name/random"
  version = "1.0.0"

  length    = 2
  separator = "-"
  prefix    = "demo"
}

output "name" {
  value = module.random_name.name
}
```

**Note**: Replace `<account>` with your Scalr account name.

## Step 4: Configure Authentication (For Local Use)

To use Scalr modules locally (outside of Scalr workspaces):

1. **Create API Token**
   - In Scalr: **Profile → Tokens**
   - Click **"Create Token"**
   - Save the token

2. **Configure Credentials**

   Create or edit `~/.terraformrc`:

   ```hcl
   credentials "app.scalr.io" {
     token = "your-scalr-api-token"
   }
   ```

   Or use environment variable:
   ```bash
   export SCALR_TOKEN="your-scalr-api-token"
   ```

3. **Test Locally**
   ```bash
   terraform init
   terraform plan
   ```

## Publishing New Versions

To publish new versions of the module:

1. **Make Changes**
   ```bash
   cd /Users/rdouber/dev/terraform-random-name
   # Make your changes...
   git add .
   git commit -m "Add new feature"
   ```

2. **Create and Push Tag**
   ```bash
   git tag -a v1.1.0 -m "Version 1.1.0 - New feature"
   git push origin main
   git push origin v1.1.0
   ```

3. **Sync in Scalr**
   - Go to **Modules → Registry**
   - Find your module
   - Click **"Sync versions"** (if auto-sync is disabled)
   - New version appears automatically

## Module Registry Features

### Version Management

- **Semantic versioning**: Required format `vX.Y.Z`
- **Auto-detection**: New tags are automatically discovered
- **Version constraints**: Use standard Terraform version syntax

### Module Documentation

Scalr displays:
- README.md content from your repository
- Input variables (from variables.tf)
- Output values (from outputs.tf)
- Examples (from examples/ directory)

### Namespace Organization

Benefits of namespaces:
- **Organization**: Group related modules
- **Ownership**: Assign team ownership
- **Access control**: Limit module access by environment
- **Discoverability**: Easier to find modules

### Workspace Integration

Modules in Scalr registry are:
- Available in all workspaces (by default)
- Cached for faster initialization
- Versioned for reproducibility
- Private to your organization

## Using Scalr Provider to Manage Modules

You can also manage modules via Terraform:

```hcl
terraform {
  required_providers {
    scalr = {
      source  = "Scalr/scalr"
      version = "~> 1.0"
    }
  }
}

provider "scalr" {
  hostname = "app.scalr.io"
  token    = var.scalr_token
}

resource "scalr_module" "random_name" {
  account_id = var.account_id
  vcs_provider_id = var.vcs_provider_id

  vcs_repo {
    identifier = "douber52/terraform-random-name"
    path       = ""
    display_identifier = "douber52/terraform-random-name"
  }
}
```

## Module Source Format

Scalr modules use this format:

```
app.scalr.io/<account>/<namespace>/<name>/<provider>
```

Example:
```
app.scalr.io/my-company/douber52/name/random
```

## Comparison: Scalr vs Spacelift Module Registry

| Feature | Scalr | Spacelift |
|---------|-------|-----------|
| **Visibility** | Private only | Public or Private |
| **Pricing** | Free on all plans | Usage-based |
| **Source Format** | `app.scalr.io/...` | `spacelift.io/...` |
| **Namespaces** | Custom namespaces | Based on VCS |
| **Authentication** | API token | API key or public |
| **Testing** | Manual | Automated test stacks |

## Troubleshooting

**Module not showing up?**
- Verify git tags exist in repository
- Check VCS integration is active
- Ensure repository access is granted
- Try clicking "Sync versions"

**Can't use module locally?**
- Verify API token in `~/.terraformrc`
- Check token hasn't expired
- Ensure correct hostname (app.scalr.io)
- Try `terraform init -upgrade`

**Version not appearing?**
- Verify tag format is `vX.Y.Z`
- Check tag is pushed to GitHub
- Wait a few minutes for sync
- Manually sync in UI

**Authentication errors?**
- Regenerate API token
- Update credentials file
- Verify account name in module source
- Check token permissions

## Best Practices

1. **Use Semantic Versioning**: Follow vX.Y.Z format strictly
2. **Document Well**: Maintain comprehensive README.md
3. **Include Examples**: Provide examples/ directory
4. **Tag Releases**: Use annotated tags with descriptions
5. **Organize with Namespaces**: Group related modules
6. **Test Before Publishing**: Verify modules work locally first
7. **Version Constraints**: Use `~>` for flexibility with safety

## Next Steps

- Create additional modules for your infrastructure
- Set up module testing workflows
- Configure namespace-based access controls
- Document module usage patterns for your team
- Consider mono-repo vs multi-repo strategy

## Resources

- [Scalr Module Registry Docs](https://docs.scalr.io/docs/private-module-registry)
- [Module Registry Blog](https://scalr.com/blog/use-scalrs-private-module-registry-to-solve-all-of-your-registry-needs)
- [Terraform Module Best Practices](https://docs.scalr.io/docs/module-best-practices)
