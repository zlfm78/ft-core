resource "aws_iam_role" "instance" {
  name               = "${local.namespace}-iamrole-${local.iamrole.name}"
  assume_role_policy = local.iamrole.assume_role_policy

  tags = {
    Name = "${local.namespace}-iamrole-instance"
  }
}


resource "aws_iam_role_policy_attachment" "instance" {
  role       = aws_iam_role.instance.name
  policy_arn = local.iamrole.policy_arn
}

resource "aws_iam_instance_profile" "instance" {
  name = "${local.namespace}-iamprofile-instance"
  role = aws_iam_role.instance.name

  tags = {
    Name = "${local.namespace}-iamprofile-${local.instanc.name}"
  }
}

resource "aws_security_group" "instance" {
  name = "${local.namespace}-sg-${local.instanc.name}"


  ingress {
    from_port   = local.instanc.allow_access.port
    to_port     = local.instanc.allow_access.port
    protocol    = "tcp"
    cidr_blocks = local.instanc.allow_access.cidr_blocks
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    name = "${local.namespace}-sg-${local.iamrole.name}"
  }

}

resource "aws_instance" "app" {
  ami                         = local.instanc.ami
  instance_type               = local.instanc.instance_type
  associate_public_ip_address = local.instanc.associate_public_ip_address
  # subnet_id                   = local.instace.subnet_id


  vpc_security_group_ids = [aws_security_group.instance.id]
  iam_instance_profile   = aws_iam_instance_profile.instance.name

  depends_on = [aws_iam_role_policy_attachment.instance]

  tags = {
    Name = "${local.namespace}-instance-${local.instanc.name}"
  }
}