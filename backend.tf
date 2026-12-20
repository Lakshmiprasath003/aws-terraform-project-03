terraform {
  backend "s3" {
    bucket       = "project-03-terraform-state-lp-628160382495-ap-south-1-an"
    key          = "project03/dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
