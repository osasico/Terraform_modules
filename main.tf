
provider "aws" {
  region = "eu-west-3"
}


resource "aws_vpc" "myapp_vpc" {
  cidr_block = var.vpc_cidr_block
  tags = {
    Name = "${var.env_prefix}-vpc"
  }
}

module "myapp_subnet" {
  source = "./modules/subnet"
  subnet_cidr_block = var.subnet_cidr_block
  env_prefix = var.env_prefix
  availability_zone = var.availability_zone
  vpc_id = aws_vpc.myapp_vpc.id
}

module "myapp_webserver" {
  source = "./modules/webserver"
  env_prefix = var.env_prefix
  availability_zone = var.availability_zone
  vpc_cidr_block = var.vpc_cidr_block
  my_ip = var.my_ip
  instance_type = var.instance_type
  public_key_location = var.public_key_location
  private_key_location = var.private_key_location
  vpc_id = aws_vpc.myapp_vpc.id
  image_name = var.image_name
  subnet_id = module.myapp_subnet.subnet.id
}

