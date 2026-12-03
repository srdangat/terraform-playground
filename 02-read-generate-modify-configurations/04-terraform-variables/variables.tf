variable "vpn_ip" {
  description = "VPN server IP address"
  default = "101.20.30.50/32"
}

variable "app_port" {
  description = "Application port number"
  default     = "8080"
}

variable "ssh_port" {
  description = "SSH access port number"
  default     = "22"
}

variable "ftp_port" {
  description = "FTP access port number"
  default     = "21"
}