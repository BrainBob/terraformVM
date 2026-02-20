terraform {
  required_providers {
    vmworkstation = {
      source  = "elsudano/vmworkstation"
      version = "~> 2.0"
    }
  }
}

provider "vmworkstation" {
  endpoint = "http://localhost:8697/api"
  username = "noname"
  password = "Borman6881!"
  https    = false
  debug    = "NONE"
}

resource "vmworkstation_virtual_machine" "new_vm" {
  sourceid     = "U64BEBTM7JPMN4EGUS0QQ5GESUC31ILC"
  denomination = "terraform-ubuntu-01"
  description  = "VM created by Terraform"
  path         = "C:\\Users\\noname\\Documents\\Virtual Machines\\terraform-ubuntu-01\\terraform-ubuntu-01.vmx"
  processors   = 2
  memory       = 2048
  state        = "off"
}

output "vm_id" {
  value = vmworkstation_virtual_machine.new_vm.id
}
