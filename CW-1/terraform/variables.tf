variable "cloud_id" {
  description = "Yandex Cloud ID"
  type        = string
}

variable "folder_id" {
  description = "Yandex Folder ID"
  type        = string
}

variable "bastion_source_cidr" {
  description = "My external IP for SSH access to Bastion"
  type        = string
}