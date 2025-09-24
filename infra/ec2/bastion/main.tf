// 단일 WEB Server 구축
resource "aws_instance" "user02-bastion" {
  ami           = "ami-077ad873396d76f6a" // Amazon Linux 2023 kernel-6.1
  instance_type = "t2.micro"
  #subnet_id = var.public_suvnet_id[0]
  subnet_id                   = element(var.public_subnet_id, 0)
  vpc_security_group_ids      = ["sg-0db4745e46a2edda3"] // ssh-accept
  key_name                    = "user02-key"             // Replace with your key pair name
  associate_public_ip_address = true

  tags = {
    Name = "user02-bastion"
  }
}
