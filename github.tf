terraform {
  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }
}

provider "github" {
  owner = "owner name"
  token = "your github organization level token"
}

resource "github_repository" "terraform-learning" {
  name        = "terraform-learning"
  description = "My terraform learning codebase"

  visibility = "public"
}
