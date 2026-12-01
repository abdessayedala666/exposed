# Equivalent of the S3 state backend. The bucket was created by hand,
# just like the S3 one.
terraform {
  backend "gcs" {
    bucket = "terraform-state-ala"
    prefix = "exposed"
  }
}
