/*
Terrafom allows saving a plan a file.
terraform plan -out infra.plan
You can run the terraform apply by referencing the plan file.
This ensures the infra state remains exactly as shown in the plan to ensure consistency
*/

resource "local_file" "foo" {
  content  = "Hellow World"
  filename = "terraform.txt"
}