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

### TODO: Create production environment
# Let Networking and other modules shared between dev and prod stay in ./main.tf
