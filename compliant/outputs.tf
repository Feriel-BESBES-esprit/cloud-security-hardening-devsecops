output "instance_id" {
  description = "ID de l'instance EC2"
  value       = aws_instance.web.id
}

output "public_ip" {
  description = "IP publique de la VM"
  value       = aws_instance.web.public_ip
}

output "security_group_id" {
  description = "ID du Security Group"
  value       = aws_security_group.web.id
}

output "ssh_command" {
  description = "Commande SSH prete a l'emploi"
  value       = "ssh -i ~/.ssh/id_ed25519 ubuntu@${aws_instance.web.public_ip}"
}
