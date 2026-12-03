################################################################################################################################
#                                            Security Group
################################################################################################################################

#Security Group for Website Monitoring Server 

resource "aws_security_group" "website-monitoring-sg" {
  name = "Website Monitoring Server SG"
  description = "Security Group created for Website Monitoring Server"
  vpc_id = var.vpc-id
  ingress {
    from_port = var.ssh-port
    to_port = var.ssh-port
    cidr_blocks = [var.my-ip]
    protocol = "tcp"
    description = "Ingress Rule for SSH Port"
  }
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Egress Rule for All port, All Traffic and All protocol"
  }
  tags = {
    Name = "Website Monitoring Server SG"
  }
}