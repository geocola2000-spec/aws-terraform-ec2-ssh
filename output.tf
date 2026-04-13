# L'IP Pubblico dell'istanza per fare SSH
output "istanza_ip_pubblico" {
  description = "Indirizzo IP pubblico dell'istanza EC2"
  value       = aws_instance.ssh.public_ip
}

# Un comando pronto da copiare e incollare nel terminale
output "comando_ssh" {
  description = "Comando per connettersi all'istanza tramite SSH"
  value       = "ssh -i 'chiave-terraform.pem' ec2-user@${aws_instance.ssh.public_ip}"
}