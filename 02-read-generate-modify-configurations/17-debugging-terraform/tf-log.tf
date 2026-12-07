/*
Terraform has detailed logs that you can enable by setting the TF_LOG env variable to any value.
You can set TF_LOG to one of the log leveles(in order of decreasing verbosity)
- TRACE: Most detailed logs
- DEBUG: Debugging information
- INFO: Informational logs
- WARN: Warnings
- ERROR: Error messages

export TF_LOG
export TF_LOG_PATH=terraform.log
*/

resource "local_file" "foo" {
  content  = "foo!"
  filename = "${path.module}/foo.txt"
}