variable "ec2_instance_type" {
  default = "t2.micro"
  type    = string
}

variable "ec2_block_device_size" {
  default = 10
  type    = number
}

variable "ec2_ami_id" {
  default = "ami-02b8269d5e85954ef"
  type    = string
}

variable "ec2_volume_type" {
  default = "gp3"
  type    = string

}