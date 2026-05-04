resource "aws_instance" "roboshop" {
    for_each = toset(var.instances)
    ami = "ami-0220d79f3f480ecf5"
    vpc_security_group_ids = [aws_security_group.my-allow-all.id]
    instance_type = "t3.micro"

    tags = {
        Name = each.key
        Terraform = true
    }
}

resource "aws_security_group" "my-allow-all" {
    name = "my-allow-all"

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    ingress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "my-allow-all"
        Terraform = true
    }
}