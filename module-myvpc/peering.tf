resource "aws_vpc_peering_connection" "main" {
    count = var.is_peering_required ? 1 : 0

    peer_vpc_id = data.aws_vpc.default.id
    vpc_id = aws_vpc.main.id

    accepter {
        allow_remote_vpc_dns_resolution = true
    }

    requester {
        allow_remote_vpc_dns_resolution = true
    }

    auto_accept = true

    tags = merge(
        var.vpc_peering_tags,
        local.common_tags,
        {
            Name = "${local.common_name}-peering"
        }
    )
}

resource "aws_route" "public-peer" {
    count = var.is_peering_required ? 1 : 0
    route_table_id = aws_route_table.public.id
    destination_cidr_block = data.aws_vpc.default.cidr_block
    vpc_peering_connection_id = aws_vpc_peering_connection.main[count.index].id
}

resource "aws_route" "private-peer" {
    count = var.is_peering_required ? 1 : 0
    route_table_id = aws_route_table.private.id
    destination_cidr_block = data.aws_vpc.default.cidr_block
    vpc_peering_connection_id = aws_vpc_peering_connection.main[count.index].id
}

resource "aws_route" "default-peer" {
    count = var.is_peering_required ? 1 : 0
    route_table_id = data.aws_route_table.main.id
    destination_cidr_block = var.vpc_cidr
    vpc_peering_connection_id = aws_vpc_peering_connection.main[count.index].id
}