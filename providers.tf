terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.0"
    }
  }
}

provider "google" {
  project    = "qwiklabs-gcp-02-b99fa44379a0"
  region     = "europe-west1"
}