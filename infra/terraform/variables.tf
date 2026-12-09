variable "subscription_id" {
  description = "Azure subscription where the assessment resources will be created."
  type        = string
}

variable "location" {
  description = "Azure region for the resource group and resources."
  type        = string
}

variable "name_prefix" {
  description = "Short prefix used in resource names."
  type        = string
  default     = "clinic-dev"
}

variable "ssh_source_cidr" {
  description = "Your public client IPv4 CIDR allowed to connect to SSH; use a /32 for one address."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.ssh_source_cidr))
    error_message = "ssh_source_cidr must be a valid IPv4 CIDR."
  }
}

variable "admin_username" {
  description = "Linux administrator account name."
  type        = string
  default     = "azureuser"
}

variable "admin_ssh_public_key" {
  description = "Contents of your SSH public key file; never provide a private key here."
  type        = string
}

variable "vm_size" {
  description = "Azure VM size. Confirm availability and cost in the selected region before applying."
  type        = string
  default     = "Standard_B1ms"
}

variable "image_version" {
  description = "Pinned Canonical Ubuntu 24.04 image version available in the selected region."
  type        = string
}

variable "acr_name" {
  description = "Globally unique 5-50 character Azure Container Registry name using lowercase letters and digits only."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]{5,50}$", var.acr_name))
    error_message = "acr_name must be 5-50 lowercase letters or digits."
  }
}

variable "github_actions_principal_id" {
  description = "Object ID of the GitHub Actions service principal used for OIDC, not its client ID."
  type        = string
}
