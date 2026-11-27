resource "aws_security_group" "web" {
    name = "${local.namespece}-sg-web"


    tags = {
      Name  = "${local.namespece}-sg-web"
    }
  
}