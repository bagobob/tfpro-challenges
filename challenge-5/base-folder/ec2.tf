resource "aws_instance" "instance" {
  for_each      = data.terraform_remote_state.subnet.outputs.subnets_ids
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  subnet_id     = each.value

}