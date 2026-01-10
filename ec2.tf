#ec2_keypair
resource "aws_key_pair" "my_key" {
  key_name   = "my-terra-key"
  public_key = file("my-terra-key.pub")

}
#Vpc
resource "aws_default_vpc" "default" {

}
resource "aws_security_group" "my_security_group" {
  name        = "Automate_sg"
  description = "This SG is created by TF"
  vpc_id      = aws_default_vpc.default.id


  #inbound
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH open"
  }


  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP open"
  }

  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Flask app"
  }

  ingress {
    from_port   = 9000
    to_port     = 9000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Sonar Qube"
  }

  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Jenkins_app"
  }
  #outbound
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "all access open outbound"
  }

  tags = {
    Name = "Automate_sg"
  }
}

#Instance
resource "aws_instance" "My_instance_TF" {
  key_name        = aws_key_pair.my_key.key_name
  security_groups = [aws_security_group.my_security_group.name]
  instance_type   = var.ec2_instance_type
  ami             = var.ec2_ami_id #ubuntu
  user_data       = file("user_data.sh")

  root_block_device {
    volume_size = var.ec2_block_device_size
    volume_type = var.ec2_volume_type
  }

  tags = {
    Name = "My_ec2_instance_TF"
  }
}