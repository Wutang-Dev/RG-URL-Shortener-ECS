terraform {
  backend "s3" {
    bucket       = "rg-url-shortener-bucket"
    key          = "persistent/terraform.tfstate"
    region       = "eu-north-1"
    encrypt      = true
    use_lockfile = true
  }
}