locals {
  sg_details = csvdecode(file("sg.csv"))
  sg_data_ingress = {for k, v in local.sg_details: k => v if v["description"] == "app-1" && v["direction"] == "in"}
  sg_data_egress = {for k, v in local.sg_details: k => v if v["description"] == "app-2" && v["direction"] == "out"}
}

variable "sg_names" {
  type = set(string)
  default = ["app-1-sg", "app-2-sg"]
}

resource "aws_security_group" "sg" {
  for_each = var.sg_names
  vpc_id      = aws_vpc.main.id
  name = each.value
}


resource "aws_vpc_security_group_ingress_rule" "sg_ingress" {
  for_each = local.sg_data_ingress
  security_group_id = aws_security_group.sg["app-1-sg"].id

  cidr_ipv4   = each.value.cidr_block
  from_port   = each.value.port
  ip_protocol = each.value.protocol
  to_port     = each.value.port
}

resource "aws_vpc_security_group_egress_rule" "sg_egress" {
  for_each = local.sg_data_egress
  security_group_id = aws_security_group.sg["app-2-sg"].id

  cidr_ipv4   = each.value.cidr_block
  from_port   = each.value.port
  ip_protocol = each.value.protocol
  to_port     = each.value.port
}