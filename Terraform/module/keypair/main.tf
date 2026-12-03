################################################################################################################################
#                                           Key pair
################################################################################################################################

#Keypair 

resource "tls_private_key" "website-monitoring-server" {
  algorithm = "RSA"
  rsa_bits = 4098
}

resource "aws_key_pair" "Windpws-monitoring-server-keypair" {
  key_name = "Website Monitoring Server Keypair"
  public_key = tls_private_key.website-monitoring-server.public_key_openssh
}

resource "local_file" "private-key" {
  content = tls_private_key.website-monitoring-server.private_key_openssh
  filename = "website-monitoring-server-keypair.pem"
}