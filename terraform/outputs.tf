output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "dc1_public_ip" {
  description = "Public IP of the Domain Controller"
  value       = aws_instance.dc1.public_ip
}

output "dc1_private_ip" {
  description = "Private IP of the Domain Controller"
  value       = aws_instance.dc1.private_ip
}

output "client1_public_ip" {
  description = "Public IP of the Client Instance"
  value       = aws_instance.client1.public_ip
}

output "client1_private_ip" {
  description = "Private IP of the Client Instance"
  value       = aws_instance.client1.private_ip
}

output "dc2_public_ip" {
  description = "Public IP of the Secondary DC"
  value       = aws_instance.dc2.public_ip
}

output "dc2_private_ip" {
  description = "Private IP of the Secondary DC"
  value       = aws_instance.dc2.private_ip
}

output "private_key_path" {
  description = "Path to the private key for password decryption"
  value       = local_file.private_key.filename
}

output "connect_info" {
  description = "Connection Info"
  value       = "Connect via RDP to ${aws_instance.dc1.public_ip} using Administrator and the decrypted password. Key file: ${local_file.private_key.filename}"
}
