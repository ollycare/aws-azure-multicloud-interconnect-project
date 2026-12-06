
resource "aws_vpn_gateway" "main" {
  vpc_id          = aws_vpc.main.id
  amazon_side_asn = 64513

  tags = {
    Name = "AWS-VGW"
  }
}

resource "aws_dx_gateway" "main" {
  name            = "AWS-Azure-GDW"
  amazon_side_asn = var.aws_dx_gateway_asn
}

resource "aws_dx_gateway_association" "main" {
  dx_gateway_id         = aws_dx_gateway.main.id
  associated_gateway_id = aws_vpn_gateway.main.id

  allowed_prefixes = [
    var.aws_vpc_cidr
  ]
}

resource "aws_vpn_gateway_route_propagation" "public" {
  vpn_gateway_id = aws_vpn_gateway.main.id
  route_table_id = aws_route_table.public.id

  depends_on = [
    aws_dx_gateway_association.main
  ]
}
