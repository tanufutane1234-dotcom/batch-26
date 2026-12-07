terraform {
  backend "s3" {
    bucket = "amz-123-s3-bucket"
    key    = "terraform.tfstate"
    region = "ap-south-1"
  }

}

provider "aws" {
  region = "ap-south-1"

}
resource "aws_instance" "Tanuja-Terraform" {
  ami                    = "ami-019b0ae26e4690753"
  instance_type          = "t3.micro"
  key_name               = "Tanuja"
  vpc_security_group_ids = ["sg-0754c2dd877454355"]
  tags = {
    Name       = "myec2instance"
    name       = "Tanuja"
    department = "IT"
    project    = "mars"
  }
}
output "instance_id" {
  value       = aws_instance.Tanuja-Terraform.id
  description = "The ID of the created EC2 instance"
}
output "instance_public_ip" {
  value       = aws_instance.Tanuja-Terraform.public_ip
  description = "The public IP address of the created EC2 instance"
}

variable "type" {
  type        = string
  description = "Type of instance to be created"
  default     = "t3.micro"
}
variable "region" {
  type        = string
  description = "Region where the instance will be created"
  default     = "ap-south-1"
}
variable "key_name" {
  type        = string
  description = "Name of the key pair to be used for SSH access"
  default     = "Tanuja"
}
variable "vpc_security_group_ids" {
  type        = list(string)
  description = "List of security group IDs to associate with the instance"
  default     = ["sg-0754c2ddb877454355"]
}
variable "tags" {
  type        = map(string)
  description = "Tags to assign to the instance"
  default = {
    Name       = "myec2instance"
    name       = "Tanuja"
    department = "IT"
    project    = "mars"
  }
}
  