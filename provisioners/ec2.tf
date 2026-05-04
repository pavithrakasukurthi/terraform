resource "aws_instance" "roboshop" {
    ami = "ami-0220d79f3f480ecf5"
    instance_type = "t3.micro"
    vpc_security_group_ids = [aws_security_group.my_allow_all.id]

    tags = {
        Name = "roboshop"
        Terraform = true
    }

    provisioner "local-exec" {
        command = "echo ${self.private_ip} > inventory"
        on_failure = continue
    }

    connection {
        type = "ssh"
        user = "ec2-user"
        password = "DevOps321"
        host = self.public_ip
    }

    provisioner "remote-exec" {
        inline = [
            "sudo dnf install nginx -y",
            "sudo systemctl start nginx",
            "sudo systemctl enable nginx"
        ]
    }

    provisioner "remote-exec" {
        inline = [
            "sudo systemctl stop nginx",
            "echo stopped nginx"
        ]
        when = destroy
    }
}


resource "aws_security_group" "my_allow_all" {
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
}