variable "vpc-cidr" {
    default = "10.0.0.0/16"
}

variable "public-subnet-cidr" {
  default = "10.0.1.0/24"
}

variable "private-subnet-cidr" {
  default = "10.0.4.0/24"
}

variable "az-1" {
  default = "ap-south-1a"
}

variable "enable-private-subnet" {
  default = false
  type = bool
  description = "Enable or Disable Private Subnet and its associated resources"
}