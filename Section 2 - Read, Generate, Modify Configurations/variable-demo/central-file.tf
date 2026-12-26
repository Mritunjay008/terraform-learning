variable "location" {
  type    = string
  default = "Central India"
}

variable "resource_group_name" {
  type    = string
  default = "tf-firewall-demo-rg"
}

variable "nsg_name" {
  type    = string
  default = "tf-firewall-demo-nsg"
}

variable "web_ports" {
  type    = list(string)
  default = ["80", "443"]
}

variable "web_source" {
  type    = string
  default = "0.0.0.0/0"
}