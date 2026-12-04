terraform {
  required_providers {
    zvirt = {
      source  = "terraform-registry.orionsoft.ru/orionsoft/zvirt"
      version = "2.0.1"
    }
  }
}

provider "zvirt" {
  hostname     = var.zvirt_hostname
  username     = var.zvirt_username
  password     = var.zvirt_password
  tls_insecure = true
}
