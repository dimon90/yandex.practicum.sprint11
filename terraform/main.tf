resource "yandex_compute_disk" "boot-disk" {
  for_each = var.virtual_machines
  name     = each.value["disk_name"]
  type     = "network-hdd"
  zone     = "ru-central1-a"
  size     = each.value["disk"]
  image_id = each.value["template"]
}

resource "yandex_vpc_network" "network-1" {
  name = "network1"
}

resource "yandex_vpc_subnet" "sprint-subnet" {
name = "sprint-subnet"
zone = "ru-central1-a"
network_id = yandex_vpc_network.network-1.id
v4_cidr_blocks = ["192.168.90.0/24"]
}

resource "yandex_compute_instance" "virtual_machine" {
  for_each        = var.virtual_machines
  name = each.value["vm_name"]

  resources {
    cores  = each.value["vm_cpu"]
    memory = each.value["ram"]
    core_fraction = each.value["cf"]
  }

  boot_disk {
    disk_id = yandex_compute_disk.boot-disk[each.key].id
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.sprint-subnet.id
    ip_address = each.value["ip"]
    nat       = each.value["nat"]
  }

  metadata = {
    ssh-keys = "s17243103:${file("~/.ssh/id_ed25519.pub")}"

    user-data = templatefile("cloud-init.tpl", {
      username = "your_username"      # Имя пользователя
      password = "YourStrongP@ssw0rd" # Пароль (рекомендуется использовать переменную)
    })
  }
}




locals {
  all_vms = [
    for vm in yandex_compute_instance.virtual_machine : {
      name = vm.name
      ip   = vm.network_interface[0].nat_ip_address != "" ? vm.network_interface[0].nat_ip_address : vm.network_interface[0].ip_address
    }
  ]

  proxy_ips = [
    for vm in yandex_compute_instance.virtual_machine :
    vm.network_interface[0].nat_ip_address
    if strcontains(vm.name, "proxy")
  ]
  web_ips = [
    for vm in yandex_compute_instance.virtual_machine :
    vm.network_interface[0].nat_ip_address
    if strcontains(vm.name, "nginx")
  ]
}


resource "local_file" "ansible_inventory" {
  content = templatefile("${path.module}/inventory.tpl", {
    websrv = local.web_ips
    proxys = local.proxy_ips
  })
  filename = "../ansible/inventory.ini"
}
