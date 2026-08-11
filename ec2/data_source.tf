data "aws_vpc" "example" {
  filter {
    name   = "tag:${var.vpc_tag[0].key}"
    values = ["${var.vpc_tag[0].value}"]
  }
}
