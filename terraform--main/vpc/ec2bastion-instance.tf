resource "aws_instance" "bastion" {

  depends_on = [
    aws_key_pair.terraform_key
  ]

  ami                         = data.aws_ami.amzlinux2.id
  instance_type               = var.instance_type
  key_name                    = aws_key_pair.terraform_key.key_name
  subnet_id                   = module.vpc.public_subnets[0]
  vpc_security_group_ids      = [aws_security_group.bastion_sg.id]
  associate_public_ip_address = true

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name}-bastion"
    }
  )
}