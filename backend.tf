provider "aws" {
  region = "ap-south-1"
}
terraform {
  backend "s3" {
    bucket         = "arya-terra-3tier-bkt"
    key            = "3tier/prod/terraform.tfstate"
    region         = "ap-south-1"
    use_lockfile =  true
    encrypt        = true
  }
}
