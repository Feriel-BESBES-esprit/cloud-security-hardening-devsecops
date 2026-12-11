variable "region" {
  description = "Region AWS"
  type        = string
  default     = "eu-north-1" # Stockholm
}

variable "project" {
  description = "Nom du projet (utilise dans les noms et tags)"
  type        = string
  default     = "pfe-devsecops"
}

variable "environment" {
  description = "Environnement"
  type        = string
  default     = "lab"
}

variable "instance_type" {
  description = "Type d'instance EC2"
  type        = string
  default     = "t3.micro"
}

variable "my_ip_cidr" {
  description = "Ton IP publique au format CIDR /32 (ex: 203.0.113.10/32). Seule source autorisee en SSH/HTTP."
  type        = string

  validation {
    condition     = can(cidrhost(var.my_ip_cidr, 0)) && endswith(var.my_ip_cidr, "/32") && var.my_ip_cidr != "0.0.0.0/32"
    error_message = "my_ip_cidr doit etre une IP unique au format x.x.x.x/32."
  }
}

variable "ssh_public_key" {
  description = "Contenu de ta cle publique SSH (ex: contenu de ~/.ssh/id_ed25519.pub)"
  type        = string
}
