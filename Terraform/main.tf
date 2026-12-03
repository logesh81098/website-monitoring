module "vpc" {
  source = "./module/vpc"
}

module "security-groups" {
  source = "./module/security-groups"
  vpc-id = module.vpc.vpc-id
}

module "keypair" {
  source = "./module/keypair"
}

module "iam" {
  source = "./module/iam"
}

module "ec2-instance" {
  source = "./module/ec2-server"
  instance-profile = module.iam.instance-profile
  security-group = module.security-groups.security-group
  subnet-id = module.vpc.public-subnet-id
  key-name = module.keypair.keypair-name
}