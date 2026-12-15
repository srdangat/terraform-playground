Provisioners are used to execute scripts on a local or remote machine as part of resource creation or destruction.

### 1. `local-exec`
- The `local-exec` provisioner invokes a local executable after a resource is created.
- **Example:** After an EC2 instance is launched, fetch its public IP address and store it in a file named `server_ip.txt`.

### 2. `remote-exec`
- The `remote-exec` provisioner allows you to execute scripts or run commands directly on a remote server.
- **Example:** After a VM is launched, install the software packages required by the application.