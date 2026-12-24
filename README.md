# personal-site

The landing page at [jan-mcsparin.me](https://jan-mcsparin.me): one static HTML file, served from a private S3 bucket through CloudFront. It's a project on the shared platform in the `infra` repo, which treats the apex domain as this project.

## Layout

```
site/index.html      The page.
infra/               Terraform for this project: bucket, CloudFront, apex A/AAAA records
.github/workflows/   checks.yml and plan.yml on every PR; deploy.yml on main (apply, sync, invalidate)
```

## What it reads from the platform

`/platform/dns/domain`, `/platform/dns/zone_id`, `/platform/dns/certificate_arn` (SSM, us-east-1). Nothing else.

## Before the first deploy

1. In the `infra` repo, add `personal-site` to the `projects` map and apply it. That creates this repo's plan and deploy roles.
2. In this repo's GitHub settings, set repository secrets `AWS_PLAN_ROLE_ARN` and `AWS_DEPLOY_ROLE_ARN` (the roles from step 1) and `TF_STATE_BUCKET` (the shared state bucket). They're secrets, not variables, because GitHub prints variables in this public repo's logs and they contain the AWS account ID.
3. Create a `production` environment limited to the `main` branch.
4. Push to `main`, or run Deploy manually from the Actions tab.

## Plans on pull requests

`plan.yml` runs a read-only `terraform plan` and shows only the counts, on the run's summary page. To see the full plan, run it locally with read-only AWS credentials. Pull requests from forks don't get a plan.

## Local preview

Open `site/index.html` in a browser. No build step.

## Later

v2: "sign in to see more", a permissions-based project list after login, reusing the shared login built for Goals to Actions.
