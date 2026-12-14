#!/usr/bin/env bash
# Run from the root of your local Sprout clone, AFTER rotating your keys.
set -e
cp "$(dirname "$0")/.gitignore" .gitignore 2>/dev/null || true

# 1. Stop tracking files that should never be in git
git rm --cached -r --ignore-unmatch .DS_Store Sprout/.env Sprout/GoogleService-Info.plist \
  Sprout.xcodeproj/xcuserdata Sprout.xcodeproj/project.xcworkspace/xcuserdata

# 2. Add the safe template
cp "$(dirname "$0")/env.example" Sprout/.env.example
git add .gitignore Sprout/.env.example

git commit -m "Remove secrets and user-specific files from tracking; add .gitignore and .env.example"

# 3. Purge them from history (needs: brew install git-filter-repo)
git filter-repo --invert-paths --force \
  --path Sprout/.env --path Sprout/GoogleService-Info.plist --path .DS_Store \
  --path Sprout.xcodeproj/xcuserdata --path Sprout.xcodeproj/project.xcworkspace/xcuserdata

echo "Now re-add the remote and force-push:"
echo "  git remote add origin https://github.com/sahilprasad-sudo/Sprout.git"
echo "  git push --force origin main"
