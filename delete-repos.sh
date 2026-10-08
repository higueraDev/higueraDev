#!/bin/bash

# Repositories to keep
KEEP_REPOS=(
  "portfolio"
  "higueraDev"
  "starwars-wiki"
  "pokemon-game"
  "pokemon-wiki"
  "blackjack"
)

# Get all repositories
echo "Fetching all repositories..."
REPOS=$(gh repo list higueraDev --limit 1000 --json nameWithOwner -q '.[].nameWithOwner' | cut -d'/' -f2)

# Convert keep list to lowercase for comparison
KEEP_REPOS_LOWER=()
for repo in "${KEEP_REPOS[@]}"; do
  KEEP_REPOS_LOWER+=("$(echo "$repo" | tr '[:upper:]' '[:lower:]')")
done

# Delete repositories
for repo in $REPOS; do
  repo_lower=$(echo "$repo" | tr '[:upper:]' '[:lower:]')
  
  # Check if repo should be kept
  if [[ " ${KEEP_REPOS_LOWER[@]} " =~ " ${repo_lower} " ]]; then
    echo "⏭️  Skipping: $repo (in keep list)"
  else
    echo "🗑️  Deleting: $repo"
    gh repo delete "higueraDev/$repo" --yes --confirm "higueraDev/$repo"
  fi
done

echo "✅ Done!"
