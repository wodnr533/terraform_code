// 단일 WEB Server 구축
resource "aws_instance" "user02-web" {
  ami           = "ami-077ad873396d76f6a" // Amazon Linux 2023 kernel-6.1
  instance_type = "t2.micro"
  #subnet_id = var.public_suvnet_id[0]
  subnet_id              = element(var.private_subnet_id, 0)
  vpc_security_group_ids = ["sg-08ea7ab47816ebe86", "sg-02e12d027c9c8963f", "sg-0db4745e46a2edda3"]
  key_name               = "user02-key" // Replace with your key pair name

  tags = {
    Name = "user02-web"
  }
}
