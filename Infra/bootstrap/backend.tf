terraform {
  backend "s3" {
    bucket       = "rg-url-shortener-bucket"
    key          = "bootstrap/terraform.tfstate"
    region       = "eu-north-1"
    encrypt      = true
    use_lockfile = true
  }
}