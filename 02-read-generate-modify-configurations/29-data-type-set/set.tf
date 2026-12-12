/*
Sets can only store unique elements
Any duplicates are automatically removed
While defining a SET, you need to also define the type of value is expected
A set does not store the order of the elements
Terraform only tracks the presence of elements, not their order
*/

variable "my-set" {
  type = set(string)
  default = [ "alice","bob","john" ]
}

output "myset" {
  value = var.my-set
}