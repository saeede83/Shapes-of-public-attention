#!/bin/bash
# Push this folder to https://github.com/saeede83/Shapes-of-public-attention
# Usage: open Terminal, cd into this folder, then run: bash push_to_github.sh

set -e
cd "$(dirname "$0")"

# Clean any broken partial .git directory left from the sandbox
if [ -d .git ]; then
  echo "Removing existing .git directory..."
  rm -rf .git
fi

echo "Initializing fresh git repo on main branch..."
git init -b main

echo "Configuring author..."
git config user.name "saeideh"
git config user.email "saeede83@gmail.com"

echo "Staging all files..."
git add -A

echo "Committing..."
git commit -m "Initial commit: three shapes of public attention

- Substack draft with four embedded charts
- Analysis plan, EDA findings, time-series outputs
- Source CSVs from Wikipedia Pageviews API (2015-2026)
- Bundled data-analytics plugin (33 skills) used in the workflow
- Session transcript reconstructing the work"

echo "Adding GitHub remote..."
git remote add origin https://github.com/saeede83/Shapes-of-public-attention.git

echo "Pushing to GitHub (will use your saved GitHub credentials)..."
git push -u origin main

echo ""
echo "Done. View at https://github.com/saeede83/Shapes-of-public-attention"
