resource "aws_instance" "my-instance" {
    ami = "ami-0220d79f3f480ecf5"
    instance_type = "t3.micro"
    vpc_security_group_ids = [aws_security_group.my-allow-all.id]
    tags = {
        Name = "my-instance"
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