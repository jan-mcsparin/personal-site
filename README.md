# personal-site

The landing page at [jan-mcsparin.me](https://jan-mcsparin.me): one static HTML file, served from a private S3 bucket through CloudFront. It's a project on the shared platform in the `infra` repo, which treats the apex domain as this project.

## Layout

```
site/index.html      The page. Add a project by copying one <li> in the Projects list.
infra/               Terraform for this project: bucket, CloudFront, apex A/AAAA records
.github/workflows/   checks.yml on every PR; deploy.yml on main (apply, sync, invalidate)
```

## What it reads from the platform

`/platform/dns/domain`, `/platform/dns/zone_id`, `/platform/dns/certificate_arn` (SSM, us-east-1). Nothing else.

## Before the first deploy

Until `AWS_DEPLOY_ROLE_ARN` is set, `deploy.yml` skips its job instead of failing. Once the variables below exist, the next push to `main` (or a manual run) deploys.

1. In the `infra` repo, add `personal-site` to the `projects` map and apply it. Its deploy role must be allowed to create Route 53 records in the shared zone and its own CloudFront distribution.
2. In this repo's GitHub settings, set repository variables `AWS_DEPLOY_ROLE_ARN` (the role from step 1) and `TF_STATE_BUCKET` (the shared state bucket).
3. Create a `production` environment (add yourself as a required reviewer if the plan allows it).
4. Push to `main`, or run Deploy manually from the Actions tab.

## Local preview

Open `site/index.html` in a browser. No build step.

## Later

v2: "sign in to see more", a permissions-based project list after login, reusing the shared login built for Goals to Actions.
