
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_key_pair" "multicloud" {
  key_name   = "multicloud-key"
  public_key = file(pathexpand(var.ssh_public_key_path))
}

resource "aws_instance" "multicloud" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.aws_instance_type
  subnet_id                   = aws_subnet.public.id
  private_ip                  = var.aws_private_ip
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.multicloud.id
  ]

  key_name = aws_key_pair.multicloud.key_name

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    volume_size           = 10
    volume_type           = "gp3"
    encrypted             = true
    delete_on_termination = true
  }

  tags = {
    Name = "AWS-EC2"
  }

  depends_on = [
    aws_route_table_association.public,
    aws_route.internet
  ]
}
