output "user02-public-ip" {
  value = aws_instance.user02-bastion.public_ip
}
