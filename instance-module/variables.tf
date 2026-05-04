variable "ami_id" {
    type = string
    default = "ami-0220d79f3f480ecf5"
    description = "AMI decides the OS of the instance"
}

variable "instance_type" {
    type = string
    description = "type of the ec2 instance"
    validation {
        condition = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
        error_message = "Enter value from t3.micro, small or medium"
    }
}

variable "sg_ids" {
    type = list
    default = []
}

variable "tags" {
    type = map
    default = {}
}