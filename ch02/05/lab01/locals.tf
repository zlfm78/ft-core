locals {
  org     = "tf-core"
  project = "lab03"

  namespace = "${local.org}-${local.project}"


  iamrole = {
    name = "instanc"
    assume_role_policy = jsonencode({
      Version = "2012-10-17"
      Statement = [
        {
          Effect = "Allow"
          Action = "sts:AssumeRole"
          Principal = {
            Service = ["ec2.amazonaws.com"]
          }
        }
      ]
    })

    policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  }
  instanc = {
    name                        = "ssm_test"
    ami                         = "ami-0c003e98ceffee43e"
    instance_type               = var.instance_type
    associate_public_ip_address = true
    #subnet_id                   = data.aws_subnet.default.name

    allow_access = {
      port        = var.service_port
      cidr_blocks = var.cidr_blocks
    }

  }
}