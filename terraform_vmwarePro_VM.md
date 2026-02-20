# How to Create a VM in VMware Workstation with Terraform: A Complete Guide

This guide explains how to use Terraform to automatically create virtual machines in VMware Workstation Pro on your Windows 11. We will cover the key requirement—the **REST API**—set it up, and write a working `.tf` file.

---

### Important Limitation: Cloning Only

Terraform cannot create a VM from scratch from an ISO image in VMware Workstation. Instead, it **clones an existing virtual machine or template**. Therefore, before you begin, you need to:

1.  **Create a base VM** (e.g., Ubuntu 22.04) manually in VMware Workstation.
2.  Install all necessary updates and `open-vm-tools` on it.
3.  Shut it down. This VM will be your "template" for cloning.

---

### Step 1: Enabling the REST API in VMware Workstation Pro

The Terraform provider communicates with VMware Workstation via the built-in REST API. It is disabled by default.

```
.\vmrest.exe --config

.\vmrest.exe -c

curl.exe -u "user:pass" http://127.0.0.1:8697/api/vms
```
Now VMware Workstation is listening for commands on the specified port.

### Step 2: Creating a Terraform Project

1.  Create a new folder for your project, for example `C:\terraform-vmw`.
2.  Inside this folder, create a file named `main.tf`.

### Step 3: Writing the `.tf` File

Open `main.tf` in a text editor (like VS Code) and paste the following code. Replace the values in `locals` with your own.

```hcl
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
  username = "user"
  password = "pass"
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
```

### Step 4: Running Terraform

Now, open PowerShell in your project folder (`C:\terraform-vmw`) and run the standard commands:

1.  **Initialization** (downloads the `elsudano/vmworkstation` provider):

    ```powershell
    terraform init
    ```

2.  **Planning** (shows what will be created):

    ```powershell
    terraform plan
    ```

3.  **Applying** (creates the VM):

    ```powershell
    terraform apply
    ```

    Enter `yes` to confirm. Terraform will connect to your VMware Workstation's REST API, clone the template, and create a new virtual machine according to the parameters in the file.

### What's the Result?

You get a fully automated way to create copies of your virtual machines. This is ideal for quickly deploying test environments or labs where you need many identical VMs.

To delete the created VM, simply run:
```powershell
terraform destroy
```
```
