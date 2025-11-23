#!/bin/bash
# Quick and Secure Migration to GitHub
# This script will prompt for credentials - NEVER hardcode tokens!

GITHUB_USER="dromarabdelmalek-beep"
REPO_NAME="ch592"

echo "================================================"
echo "CH592 Repository Migration"
echo "================================================"
echo ""
echo "Target: https://github.com/${GITHUB_USER}/${REPO_NAME}"
echo ""
echo "Make sure you have:"
echo "  1. Created the repository on GitHub"
echo "  2. Generated a NEW Personal Access Token"
echo "  3. Revoked the old exposed token"
echo ""
read -p "Ready to proceed? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Migration cancelled."
    exit 1
fi

# Add new remote (will prompt for credentials)
echo ""
echo "Adding remote repository..."
git remote add github-new "https://github.com/${GITHUB_USER}/${REPO_NAME}.git"

# Get current branch
CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD)
echo "Current branch: ${CURRENT_BRANCH}"

# Configure credential caching for this session
git config --global credential.helper 'cache --timeout=3600'

echo ""
echo "================================================"
echo "Pushing to GitHub..."
echo "================================================"
echo ""
echo "When prompted:"
echo "  Username: ${GITHUB_USER}"
echo "  Password: [Paste your NEW token]"
echo ""

# Push current branch
git push -u github-new "${CURRENT_BRANCH}"

if [ $? -eq 0 ]; then
    echo ""
    echo "✓ Successfully pushed ${CURRENT_BRANCH}"
    echo ""
    read -p "Push all branches? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git push github-new --all
    fi
    
    echo ""
    read -p "Push all tags? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git push github-new --tags
    fi
    
    echo ""
    echo "================================================"
    echo "✓ Migration Complete!"
    echo "================================================"
    echo ""
    echo "Repository: https://github.com/${GITHUB_USER}/${REPO_NAME}"
    echo ""
    echo "IMPORTANT: Now revoke your temporary token!"
    echo "Visit: https://github.com/settings/tokens"
    echo ""
else
    echo ""
    echo "✗ Push failed. Check your credentials and try again."
    echo ""
fi
