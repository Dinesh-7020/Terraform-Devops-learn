output "ec2_public_ip" {
  value = aws_instance.My_instance_TF.public_ip
}

output "ec2_public_dns" {
  value = aws_instance.My_instance_TF.public_dns
}

output "ec2_private_ip" {
  value = aws_instance.My_instance_TF.private_ip
}