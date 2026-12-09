output "public_ip_address" {
  description = "Static public IPv4 address for the VM."
  value       = azurerm_public_ip.vm.ip_address
}

output "http_url" {
  description = "HTTP landing page URL."
  value       = "http://${azurerm_public_ip.vm.ip_address}/"
}

output "ssh_command" {
  description = "SSH command template; replace the key path with your private key's local path."
  value       = "ssh -i <private-key-path> ${var.admin_username}@${azurerm_public_ip.vm.ip_address}"
}

output "acr_name" {
  description = "Azure Container Registry name used by the build pipeline."
  value       = azurerm_container_registry.main.name
}

output "acr_login_server" {
  description = "Private registry hostname for image tags."
  value       = azurerm_container_registry.main.login_server
}

output "resource_group_name" {
  description = "Resource group containing the VM and registry."
  value       = azurerm_resource_group.main.name
}

output "vm_name" {
  description = "VM name used by the Azure deployment workflow."
  value       = azurerm_linux_virtual_machine.vm.name
}
