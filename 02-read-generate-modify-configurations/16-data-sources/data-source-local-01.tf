/*
Data sources allow terraform to use/fetch info defined outside of terraform
*/

# ${path.module} returns the current file system path where your code is located.
data "local_file" "foo" {
  filename = "${path.module}/demo.txt"
}

output "data" {
  value = data.local_file.foo.content
}