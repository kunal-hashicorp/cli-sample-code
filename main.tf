terraform { 
  cloud { 
    hostname = "ks-docker-md.tf-support.hashicorpdemo.com" 
    organization = "ks-test" 

    workspaces { 
      name = "ks-test3" 
    } 
  } 
}

terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "3.6.2"
    }
  }
}

provider "random" {}

resource "random_string" "test" {
  length  = 16
  special = true
}

