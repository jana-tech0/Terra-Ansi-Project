resource "aws_instance" "web_servers" {
  count = var.instance_count

  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_ids[count.index % length(var.subnet_ids)]
  vpc_security_group_ids = var.security_group_ids

  # user_data per server (optional files, fallback to a default message)
  user_data = (
    count.index < length(var.user_data_files)
    ? file(var.user_data_files[count.index])
    : <<-EOF
        #!/bin/bash
        echo "No user data provided for this instance" > /var/www/html/index.html
      EOF
  )

  tags = {
    Name = "web-server-${count.index + 1}"
  }
}
