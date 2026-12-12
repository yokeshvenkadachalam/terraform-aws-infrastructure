variable "my_instance_type" {
     type = string
     default = "t3.micro"
}
variable "my_ami" {
    type = string
    default = "ami-088eb9d59b000755d"
  
}

variable "client_name" {
    type = string
    default = "default"
  
}
variable "Managed_by" {
    type = string
    default = "DevOps"
  
}