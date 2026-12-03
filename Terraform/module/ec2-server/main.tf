################################################################################################################################
#                                                EC2 Instance
################################################################################################################################

resource "aws_instance" "website-monitoring-server" {
  ami = var.ami-id
  instance_type = var.instance-type
  iam_instance_profile = var.instance-profile
  vpc_security_group_ids = [var.security-group]
  subnet_id = var.subnet-id
  key_name = var.key-name
  tags = {
    Name = "Website Monitoring Server"
  }
}