#!/bin/sh
set -eu
mvn -B test --file pom.xml
existing_pr=$(gh pr list --repo Majeed711/Lab4-2024130064 --base main --head dev --state open --json url --jq '.[0].url // empty')
if [ -n "$existing_pr" ]; then
  printf '%s\n' "Existing pull request: $existing_pr"
else
  gh pr create --repo Majeed711/Lab4-2024130064 --base main --head dev --title 'Lab4：Jenkins验证dev分支并补充CI说明' --body-file ci/jenkins-pr-body.md
fi
