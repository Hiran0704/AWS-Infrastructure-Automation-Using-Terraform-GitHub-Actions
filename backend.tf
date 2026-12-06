terraform {
  backend "s3" {
    bucket       = "hiran-terraform-state-2026-1206"
    key          = "terraform/state/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
