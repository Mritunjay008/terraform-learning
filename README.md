# Terraform Learning - Azure

Terraform practicals following Zeal Vora's course, using Microsoft Azure instead
of AWS for cloud infrastructure.

## Course sections

| Section | Topic | Status |
| --- | --- | --- |
| 1 | [Deploying Infrastructure with Terraform](<./Section 1 - Deploying Infrastructure with Terraform/README.md>) | First two exercises |
| 2 | [Read, Generate, Modify Configurations](<./Section 2 - Read, Generate, Modify Configurations/README.md>) | Next exercises |

## Working with practicals

- Section folders contain reference code for reading and learning.
- Exercises `tf-learning01` and `tf-learning02` belong to Section 1. New exercises
  start in Section 2 with `tf-learning03`, continuing the exercise numbering.
- Run Terraform only from the local `practical` folder, which is ignored by Git.
- Reference folders omit generated provider caches and lock files. The active
  local practical retains its provider configuration and lock file; recreate
  its cache with `terraform init` when needed.
- Local Terraform state, provider caches, saved plans, variable values, and
  private keys must not be committed.
- Review changes before applying or destroying resources. The first practical
  also manages this GitHub repository, so destroying it can delete the repository.

## Course reference

[Zeal Vora's original course repository](https://github.com/zealvora/terraform-beginner-to-advanced-resource)
provides the course organization. Cloud-specific practicals here use Azure.
