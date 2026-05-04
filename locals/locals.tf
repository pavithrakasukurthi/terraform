locals {
    ami_id = data.aws_ami.joindevops.id
    common_name = "${var.project}-${var.environment}"
    instance_type = "t3.micro"
    ec2_tags = merge (
        var.common_tags ,
        {
            Name = "${local.common_name}-local-demo"
        }
    )
}