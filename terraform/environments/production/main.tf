terraform {
  cloud {
    organization = "krme-org"

    workspaces {
      name = "kkm-terraform-production"
    }
  }
}

provider "aws" {
  region = "eu-west-2"
}
