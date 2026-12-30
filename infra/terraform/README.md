# Terraform — CI/CD resources

Manages the AWS resources used by the GitHub Actions pipeline:

| Resource | Name |
|---|---|
| ECR repository | `cadence-backend` |
| IAM OIDC provider | `token.actions.githubusercontent.com` |
| IAM role | `cadence-github-actions` |
| Inline policy | `cadence-github-actions-deploy` |

The ALB, CloudFront, ECS cluster/service, and the task definition are out of
scope (the task definition is deployed by the pipeline from
`infra/cadence-backend-taskdef.json`).

## Usage

```bash
cd infra/terraform
terraform init
terraform plan      # expected: "No changes."
```

State is stored locally (`terraform.tfstate`, git-ignored). Keep a backup;
losing it means re-importing the resources.
