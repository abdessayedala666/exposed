terraform {
  backend "s3" {
    bucket = "ansible-bucket-ala"
    key    = "terraform.tfstate"
    region = "eu-north-1"
  }
}