resource "aws_instance" "my-instance" {
    ami = local.ami_id
    instance_type = local.instance_type
    vpc_security_group_ids = [aws_security_group.my-allow-all.id]
    tags = local.ec2_tags
}

resource "aws_security_group" "my-allow-all" {
    name = "${local.common_name}-allow-all"

    egress {
        from_port = var.egress_from_port
        to_port = var.egress_to_port
        protocol = var.protocol
        cidr_blocks = var.cidr_block
    }
    ingress {
        from_port = var.ingress_from_port
        to_port = var.ingress_to_port
        protocol = var.protocol
        cidr_blocks = var.cidr_block
    }

    tags = local.ec2_tags
}