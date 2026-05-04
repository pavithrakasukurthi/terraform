variable "project" {
    default = "roboshop"
}

variable "environment" {
    default = "dev"
}

variable "instance_type" {
    default = "t3.small"
}

variable "egress_from_port" {
    default = 0
}

variable "egress_to_port" {
    default = 0
}

variable "ingress_from_port" {
    default = 0
}

variable "ingress_to_port" {
    default = 0
}

variable "protocol" {
    type = string
    default = "-1"
}

variable "cidr_block" {
    default = ["0.0.0.0/0"]
}

variable "common_tags" {
    type = map
    default = {
        Terraform = "true"
        Environment = "dev"
        Project = "roboshop"
    }
}