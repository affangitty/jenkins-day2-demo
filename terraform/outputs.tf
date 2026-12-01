output "vpc_id" {
  value = aws_vpc.training.id
}

output "subnet_id" {
  value = aws_subnet.training.id
}

output "security_group_id" {
  value = aws_security_group.training.id
}
