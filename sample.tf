provider "aws" {
  region = "ap-south-1"
  
}
resource "aws_instance" "Terraform" {
  ami = "ami-019b0ae26e4690753"
  instance_type = "t3.micro"
  key_name = "Tanuja"
  vpc_security_group_ids = ["sg-0c32a8291aa9d3865"]
  tags = {
    Name = "myec2instance"
    name = "Tanuja"
    department = "IT"
    project = "mars"    
  }
}
  
