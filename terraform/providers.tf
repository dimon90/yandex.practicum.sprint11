terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
  required_version = ">= 0.13"
}

provider "yandex" {
  token     = "<TOKEN>"
  cloud_id  = "<TOKEN>"
  folder_id = "<TOKEN>"

  zone = "ru-central1-a"
}
