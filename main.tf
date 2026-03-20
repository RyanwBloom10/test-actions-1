terraform {
  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }
}

provider "github" {
  # Uses GITHUB_TOKEN or other env-based auth when you run `terraform`.
}

# Existing repo in your GitHub account; Terraform will NOT create it,
# only attach branch protection rules to it.
# Change owner/name if needed, or just the name if it's under your user.
locals {
  repo_name = "test-actions-1"
}

resource "github_branch_protection" "main" {
  # Use the existing repository name directly
  repository_id = local.repo_name
  pattern       = "main"

  enforce_admins                  = true
  require_conversation_resolution = true

  required_status_checks {
    strict   = false
    contexts = ["branch-protection-test"]
  }

  required_pull_request_reviews {
    dismiss_stale_reviews           = true
    required_approving_review_count = 1
  }
}