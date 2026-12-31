output "web_public_ip" {
  description = "Public IP of the web server"
  value       = aws_eip.web.public_ip
}

output "db_private_ip" {
  description = "Private IP of the database server"
  value       = aws_instance.db.private_ip
}

output "application_url" {
  description = "Open this in the browser after the Ansible playbook has finished"
  value       = "http://${aws_eip.web.public_ip}"
}

# Write the Ansible inventory, so the IPs do not have to be copied by hand
resource "local_file" "ansible_inventory" {
  filename        = "${path.module}/../ansible/inventory.ini"
  file_permission = "0644"

  content = templatefile("${path.module}/inventory.tftpl", {
    web_public_ip  = aws_eip.web.public_ip
    web_private_ip = aws_instance.web.private_ip
    db_private_ip  = aws_instance.db.private_ip
    private_key    = var.private_key_path
  })
}
