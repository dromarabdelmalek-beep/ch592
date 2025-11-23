# GitHub Repository Migration Guide

## ⚠️ IMPORTANT SECURITY NOTICE

**You previously shared your GitHub Personal Access Token publicly. This is a critical security issue!**

### Immediate Action Required:

1. **Revoke the exposed token NOW:**
   - Visit: https://github.com/settings/tokens
   - Find your token in the list
   - Click "Delete" or "Revoke"
   - Confirm deletion

2. **Why this matters:**
   - Anyone with your token can access your repositories
   - They can read, modify, or delete your code
   - They can commit code in your name
   - The token may have been captured by web scrapers

---

## Safe Migration Process

### Step 1: Create a New Personal Access Token

1. Go to https://github.com/settings/tokens
2. Click "Generate new token" → "Generate new token (classic)"
3. Name it: `CH592 Repository Migration`
4. Set expiration: 7 days (for temporary use)
5. Select scopes:
   - ✅ `repo` (Full control of private repositories)
6. Click "Generate token"
7. **COPY the token and save it temporarily** (you won't see it again)
8. **DO NOT share this token with anyone or commit it to git**

### Step 2: Create New Repository on GitHub

1. Go to https://github.com/new
2. Fill in:
   - **Owner:** dromarabdelmalek-beep
   - **Repository name:** `ch592` (or your preferred name)
   - **Description:** `CH592 RISC-V BLE Microcontroller Firmware Examples and Applications`
   - **Visibility:** Choose Public or Private
   - **DO NOT** initialize with README, .gitignore, or license
3. Click "Create repository"

### Step 3: Configure Git Credentials

Choose ONE method:

#### Method A: Using Git Credential Manager (Recommended)

```bash
# Configure git to cache credentials for 1 hour
git config --global credential.helper 'cache --timeout=3600'
```

#### Method B: Using Personal Access Token in URL (Less Secure)

```bash
# Add remote with token embedded (will be stored in .git/config)
git remote add github-new https://YOUR_TOKEN@github.com/dromarabdelmalek-beep/ch592.git
```

**⚠️ Warning:** Method B stores the token in plain text in `.git/config`

### Step 4: Execute Migration

Run the migration script:

```bash
cd /home/user/ch592
chmod +x migrate_to_github.sh
./migrate_to_github.sh
```

**OR** do it manually:

```bash
# Add new remote
git remote add github-new https://github.com/dromarabdelmalek-beep/ch592.git

# Push current branch
git push -u github-new claude/firmware-integration-documentation-01AogkmgRWtJf17TGDu8uqjP

# Push all branches (optional)
git push github-new --all

# Push all tags (optional)
git push github-new --tags
```

When prompted:
- **Username:** `dromarabdelmalek-beep`
- **Password:** Paste your NEW Personal Access Token

### Step 5: Verify Migration

1. Visit: https://github.com/dromarabdelmalek-beep/ch592
2. Verify all files are present:
   - Applications/SmartFoodLabel/
   - FIRMWARE_INTEGRATION_GUIDE.md
   - EVT/
   - All commits are present
3. Check branches and tags

### Step 6: Clean Up

After successful migration:

```bash
# Remove the new remote if you used Method B (token in URL)
git remote remove github-new

# Delete the migration script
rm migrate_to_github.sh

# Revoke the temporary token
# Go to https://github.com/settings/tokens and delete it
```

---

## Alternative: Using GitHub CLI (More Secure)

If you have GitHub CLI installed:

```bash
# Install GitHub CLI (if not installed)
# Linux: https://github.com/cli/cli/blob/trunk/docs/install_linux.md

# Login to GitHub
gh auth login

# Create new repository
gh repo create dromarabdelmalek-beep/ch592 \
  --public \
  --description "CH592 RISC-V BLE Microcontroller Firmware" \
  --source=. \
  --remote=github-new

# Push current branch
git push github-new HEAD

# Push all branches
git push github-new --all

# Push all tags
git push github-new --tags
```

---

## Recommended Repository Settings

After migration, configure your repository:

### 1. Repository Settings

- **Description:** "CH592 RISC-V BLE Microcontroller - Firmware Examples, Sensor Integration, and E-Paper Display Applications"
- **Topics:** `ch592`, `risc-v`, `ble`, `firmware`, `embedded`, `iot`, `sensors`, `e-paper`
- **Website:** (optional)

### 2. Branch Protection

For main/master branch:
- Go to Settings → Branches → Add rule
- Branch name pattern: `main` or `master`
- Enable:
  - ✅ Require pull request reviews before merging
  - ✅ Require status checks to pass before merging

### 3. Add .gitignore

Create `.gitignore` if not present:

```gitignore
# Build artifacts
*.o
*.elf
*.hex
*.bin
*.map
*.lst
*.d
build/

# IDE files
.vscode/
.idea/
*.code-workspace

# OS files
.DS_Store
Thumbs.db

# Credentials (IMPORTANT!)
*.token
*_credentials.sh
.env
```

### 4. Add LICENSE

Choose an appropriate license:
- MIT License (permissive)
- Apache 2.0 (permissive with patent grant)
- GPL-3.0 (copyleft)

### 5. Update README

Add badges to README.md:

```markdown
# CH592 Firmware Repository

[![GitHub](https://img.shields.io/github/license/dromarabdelmalek-beep/ch592)](LICENSE)
[![GitHub stars](https://img.shields.io/github/stars/dromarabdelmalek-beep/ch592)](https://github.com/dromarabdelmalek-beep/ch592/stargazers)

...
```

---

## Security Best Practices

### ✅ DO:
- Create short-lived tokens (7-30 days)
- Use fine-grained permissions
- Delete tokens after use
- Use Git Credential Manager
- Enable 2FA on GitHub
- Review access tokens regularly

### ❌ DON'T:
- Share tokens publicly
- Commit tokens to repositories
- Use tokens in public forums
- Give tokens more permissions than needed
- Leave unused tokens active

---

## Troubleshooting

### Error: "Authentication failed"
- Token may be expired or invalid
- Create a new token with correct permissions
- Ensure token has `repo` scope

### Error: "Repository already exists"
- Choose a different repository name
- Or delete the existing empty repository first

### Error: "Permission denied"
- Verify you're using the correct username
- Check token has write permissions
- Ensure you own the target repository

### Large Repository Push Fails
- Use `git lfs` for large files
- Push branches individually
- Increase git http.postBuffer:
  ```bash
  git config --global http.postBuffer 524288000
  ```

---

## What Gets Migrated

✅ **Included:**
- All commits and commit history
- All branches
- All tags
- All files and directories
- Commit authors and dates

❌ **Not Included:**
- Issues
- Pull requests
- Wiki
- GitHub Actions workflows (unless committed)
- Repository settings
- Collaborators

---

## Quick Reference Commands

```bash
# Check remotes
git remote -v

# Add new remote
git remote add github-new https://github.com/dromarabdelmalek-beep/ch592.git

# Push specific branch
git push github-new branch-name

# Push all branches
git push github-new --all

# Push all tags
git push github-new --tags

# Remove remote
git remote remove github-new

# Set new default remote
git remote rename origin old-origin
git remote rename github-new origin
```

---

## Support

If you encounter issues:

1. Check GitHub Status: https://www.githubstatus.com/
2. Review GitHub Docs: https://docs.github.com/
3. Check token permissions
4. Verify network connectivity
5. Try again with a fresh token

---

**Remember:** After migration, immediately revoke any tokens you created for this process!

Good luck with your migration! 🚀
