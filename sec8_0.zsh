R=lightningdocfd/gh-setup-test
ID=$(gh api user --jq .id)
gh api -X PUT repos/$R/environments/release --input - <<JSON
{"reviewers":[{"type":"User","id":$ID}],"prevent_self_review":false,"deployment_branch_policy":{"protected_branches":false,"custom_branch_policies":true}}
JSON
gh api -X POST repos/$R/environments/release/deployment-branch-policies -f name='v*' -f type=tag
