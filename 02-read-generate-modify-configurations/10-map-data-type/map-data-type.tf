variable "my-map" {
  type = map
  default = {
    Name = "Sanket"
    Location = "IND"
  }
}

output "variable_value" {
  value = var.my-map
}



/*
A map data type represents a collection of key-valu pair elements
variable "instance_tags"{
    type = map
    default = {
        Name = "app-server"
        Envionment = "development"
        Team = "payments"
    }
}
*/