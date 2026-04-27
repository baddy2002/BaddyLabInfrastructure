terraform {
  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 4.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.0"
    }
  }
}

provider "kubernetes" {
  config_path = "~/.kube/config_pentium" #TODO: Il file che abbiamo configurato prima
}

provider "cloudflare" {
  api_token = var.cloudflare_api_token
}