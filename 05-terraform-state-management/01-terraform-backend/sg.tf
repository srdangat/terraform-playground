/*
- Backends primarily determine where terraform stores its state file.
- When you do not specify a backend block in your terraform confuguration,terraform uses the default local backend that store terrfom.tfstate in ths same project folder.
- Terraform supports wide variety of remote backens to store state file info.(consul, s3, azurerm, gcs)
- The local backend stores state on the local filesystem, locks that state using system APIs, and performs operations locally.
*/

resource "aws_security_group" "prod" {
  name = "production-sg"
}