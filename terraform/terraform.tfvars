virtual_machines = {
    "proxy" = {
      vm_name      = "proxy"
      vm_desc      = "Balancer"
      vm_cpu       = 2 
      cf           = 20
      ram          = 1 
      disk         = 10 
      disk_name    = "proxy-ubuntu-24-disk"
      ip           = "192.168.90.50"
      nat          = true
      template     = "fd80293ig2816a78q276" # ID образа ОС для использования
    },
    "nginx_1" = {
      vm_name      = "nginx_1"
      vm_desc      = "First NgnixVM"
      vm_cpu       = 2 
      cf           = 20
      ram          = 1 
      disk         = 10
      disk_name    = "nginx-1-ubuntu-24-disk"
      ip           = "192.168.90.60"
      nat          = true
      template     = "fd80293ig2816a78q276" # ID образа ОС для использования
    },
    "nginx_2" = {
      vm_name      = "nginx_2"
      vm_desc      = "Second NgnixVM"
      vm_cpu       = 2
      cf           = 20
      ram          = 1
      disk         = 10
      disk_name    = "nginx-2-ubuntu-24-disk"
      ip           = "192.168.90.70"
      nat          = true
      template     = "fd80293ig2816a78q276" # ID образа ОС для использования

    }
}
