resource "aws_security_group" "main" {
    name = var.sg_name
    vpc_id = local.vpc_id
    description = "Security group used to define inbound rules to ec2 instance"

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = merge(
        var.sg_tags,
        local.common_tags,
        {
            Name = "${local.common_name}-sg"
        }
    )
}