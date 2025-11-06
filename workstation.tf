# module "ec2_instance" {
#   source  = "terraform-aws-modules/ec2-instance/aws"
#   version = "5.0.0"

#   name = "workstation"
  
#   instance_type          = "t2.micro"
#   ami = "ami-0b4f379183e5706b9" # devops-practice which is cenots8
#   vpc_security_group_ids = [aws_security_group.allow_tls.id]
#   subnet_id              = "subnet-0c3b177675c3a6f66" # replace with your subnet id
#   user_data = file("docker.sh")
#   tags = {
#     Terraform   = "true"
#     Environment = "dev"
#   }
# }

resource "aws_instance" "workstation" {
  ami           = "ami-0b4f379183e5706b9"
  instance_type = "t2.micro"
#   key_name      = var.key_name   # Add key if needed

  vpc_security_group_ids = [aws_security_group.allow_tls.id]
  subnet_id              = "subnet-0c3b177675c3a6f66"

  user_data = file("docker.sh")

  tags = {
    Name        = "workstation"
    Terraform   = "true"
    Environment = "dev"
  }
}


resource "aws_security_group" "allow_tls" {
  name        = "allow_all_minkube"
  description = "Allow All traffic for minikube"

  ingress {
    description      = "All traffic from VPC"
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = {
    Name = "allow_all_minkube"
  }
}