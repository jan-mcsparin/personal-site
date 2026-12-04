# The bucket name is passed at init time, so it is never committed:
#   terraform init -backend-config="bucket=<name>"
terraform {
  backend "s3" {
    key          = "projects/jan-mcsparin-site/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
