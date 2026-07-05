output "vm_ips" {
  description = "Внешние IP-адреса всех ВМ"
  value = {
    for key, vm in yandex_compute_instance.virtual_machine :
    key => vm.network_interface.0.nat_ip_address
  }
}
