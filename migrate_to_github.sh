#!/bin/bash
# Secure Repository Migration Script
# DO NOT commit this file with your token!

# Configuration
GITHUB_USERNAME="dromarabdelmalek-beep"
REPO_NAME="ch592"  # or whatever you want to name it
NEW_REPO_URL="https://github.com/${GITHUB_USERNAME}/${REPO_NAME}.git"

echo "========================================="
echo "CH592 Repository Migration Script"
echo "========================================="
echo ""

# Step 1: Create the repository on GitHub first
echo "Step 1: Create a new repository on GitHub"
echo "   1. Go to https://github.com/new"
echo "   2. Repository name: ${REPO_NAME}"
echo "   3. Description: CH592 Firmware Examples and Applications"
echo "   4. Choose Public or Private"
echo "   5. DO NOT initialize with README, .gitignore, or license"
echo "   6. Click 'Create repository'"
echo ""
read -p "Press Enter after creating the repository on GitHub..."

# Step 2: Add new remote
echo ""
echo "Step 2: Adding new remote..."
git remote add github-new "${NEW_REPO_URL}"

# Step 3: Get current branch
CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD)
echo "Current branch: ${CURRENT_BRANCH}"

# Step 4: Push to new repository
echo ""
echo "Step 3: Ready to push to new repository"
echo "Repository URL: ${NEW_REPO_URL}"
echo ""
echo "You will be prompted for your GitHub credentials:"
echo "  Username: ${GITHUB_USERNAME}"
echo "  Password: Use your Personal Access Token (create a NEW one!)"
echo ""
read -p "Press Enter to continue..."

# Push current branch
echo ""
echo "Pushing current branch: ${CURRENT_BRANCH}..."
git push -u github-new "${CURRENT_BRANCH}"

# Step 5: Push all branches (optional)
echo ""
read -p "Do you want to push all branches? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Pushing all branches..."
    git push github-new --all
fi

# Step 6: Push tags (optional)
echo ""
read -p "Do you want to push all tags? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Pushing all tags..."
    git push github-new --tags
fi

echo ""
echo "========================================="
echo "Migration Complete!"
echo "========================================="
echo ""
echo "Your repository is now available at:"
echo "https://github.com/${GITHUB_USERNAME}/${REPO_NAME}"
echo ""
echo "Next steps:"
echo "  1. Verify the repository on GitHub"
echo "  2. Update README if needed"
echo "  3. Set repository visibility (public/private)"
echo "  4. Configure branch protection rules"
echo ""
