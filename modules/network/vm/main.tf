resource "azurerm_linux_virtual_machine" "vm" {
  name                = "vm-demo"
  resource_group_name = var.rg_name
  location            = var.location
  size                = "Standard_B1s"
  admin_username      = "azureuser"

  network_interface_ids = [var.nic_id]

  admin_password = var.password

  disable_password_authentication = false
}