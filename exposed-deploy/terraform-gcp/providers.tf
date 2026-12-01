terraform {
  required_version = ">= 1.6.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 8.0"
    }
    tls = {
      source = "hashicorp/tls"
    }
    local = {
      source = "hashicorp/local"
    }
  }
}

# Credentials are NOT set here. The provider picks them up automatically from
# Application Default Credentials:
#   - locally: `gcloud auth application-default login`
#   - in CI:   google-github-actions/auth (sets GOOGLE_APPLICATION_CREDENTIALS)
provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}
