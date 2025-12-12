data "aws_subnet" "subnet-subnet1" {
  vpc_id            = aws_vpc.main.id
  availability_zone = "us-east-1a"
}

data "aws_subnet" "subnet-subnet2" {
  vpc_id            = aws_vpc.main.id
  availability_zone = "us-east-1b"
}

output "subnets_ids" {
  value = toset([data.aws_subnet.subnet-subnet1.id, data.aws_subnet.subnet-subnet2.id])
}

data "terraform_remote_state" "subnet" {
  backend = "local"
}

data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}