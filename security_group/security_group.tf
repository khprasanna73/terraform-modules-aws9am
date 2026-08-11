resource "aws_security_group" "ssh_port" {
  name        = var.sg_name[0].name
  description = var.sg_name[0].description
  vpc_id      = data.aws_vpc.example.id

    ingress {
        description = var.sg_ingress[0].description
        from_port   = var.sg_ingress[0].port
        to_port     = var.sg_ingress[0].port
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
      }
    
    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
            }
    tags = {
        Name = "ssh_security_group"
    }

}
