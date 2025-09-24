output "vpc_id" {
  value = aws_vpc.user02-vpc.id
}

output "user02_public01_id" {
  value = aws_subnet.user02-public01.id
}

output "user02_public02_id" {
  value = aws_subnet.user02-public02.id
}

output "user02_private01_id" {
  value = aws_subnet.user02-private01.id
}

output "user02_private02_id" {
  value = aws_subnet.user02-private02.id
}
