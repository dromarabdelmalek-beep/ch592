#!/bin/bash
# Secure Migration Script - No hardcoded credentials!

set -e  # Exit on error

GITHUB_USER="dromarabdelmalek-beep"
REPO_NAME="ch592"
NEW_REMOTE_URL="https://github.com/${GITHUB_USER}/${REPO_NAME}.git"

echo ""
echo "=============================================="
echo "  CH592 Secure Repository Migration"
echo "=============================================="
echo ""
echo "Target: ${NEW_REMOTE_URL}"
echo ""
echo "SECURITY CHECKLIST:"
echo "  [?] Have you revoked the two exposed tokens?"
echo "  [?] Have you created the repository on GitHub?"
echo "  [?] Have you generated ONE new secure token?"
echo ""
read -p "All checks completed? (yes/no): " response

if [[ "$response" != "yes" ]]; then
    echo ""
    echo "Please complete the security checklist first."
    echo "Visit: https://github.com/settings/tokens"
    exit 1
fi

echo ""
echo "Great! Let's proceed with migration."
echo ""

# Check if remote already exists
if git remote get-url github-new &> /dev/null; then
    echo "Removing existing 'github-new' remote..."
    git remote remove github-new
fi

# Add new remote
echo "Adding GitHub remote..."
git remote add github-new "${NEW_REMOTE_URL}"

# Configure credential helper to cache for 1 hour
echo "Configuring credential cache..."
git config --global credential.helper 'cache --timeout=3600'

# Get current branch
CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD)

echo ""
echo "=============================================="
echo "  Ready to Push"
echo "=============================================="
echo ""
echo "Current branch: ${CURRENT_BRANCH}"
echo "Unpushed commits: 1"
echo ""
echo "You will now be prompted for credentials:"
echo "  Username: ${GITHUB_USER}"
echo "  Password: [Paste your NEW token here]"
echo ""
echo "IMPORTANT: Paste the token in the terminal,"
echo "           NOT in any chat or message!"
echo ""
read -p "Press Enter to continue..."

# Push current branch
echo ""
echo "Pushing to GitHub..."
if git push -u github-new "${CURRENT_BRANCH}"; then
    echo ""
    echo "✓ Successfully pushed ${CURRENT_BRANCH}"
    
    # Ask about other branches
    OTHER_BRANCHES=$(git branch -r | grep -v HEAD | grep -v "${CURRENT_BRANCH}" | wc -l)
    if [ "$OTHER_BRANCHES" -gt 0 ]; then
        echo ""
        read -p "Push all other branches? (y/n): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            git push github-new --all
            echo "✓ All branches pushed"
        fi
    fi
    
    # Ask about tags
    TAGS=$(git tag | wc -l)
    if [ "$TAGS" -gt 0 ]; then
        echo ""
        read -p "Push all tags? (y/n): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            git push github-new --tags
            echo "✓ All tags pushed"
        fi
    fi
    
    echo ""
    echo "=============================================="
    echo "  ✓ Migration Successful!"
    echo "=============================================="
    echo ""
    echo "Your repository is now available at:"
    echo "https://github.com/${GITHUB_USER}/${REPO_NAME}"
    echo ""
    echo "FINAL SECURITY STEP:"
    echo "  1. Visit: https://github.com/settings/tokens"
    echo "  2. DELETE the token you just used"
    echo "  3. You can create new tokens later as needed"
    echo ""
    echo "Optional: Update default remote"
    read -p "Set github-new as default 'origin'? (y/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git remote rename origin old-origin
        git remote rename github-new origin
        echo "✓ GitHub is now your default remote"
        echo ""
        echo "Old remote preserved as 'old-origin'"
    fi
    
else
    echo ""
    echo "✗ Push failed!"
    echo ""
    echo "Common issues:"
    echo "  - Wrong username or token"
    echo "  - Repository doesn't exist on GitHub"
    echo "  - Token lacks 'repo' permission"
    echo "  - Network connectivity issues"
    echo ""
    echo "Please check and try again."
    exit 1
fi
