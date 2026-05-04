variable "instance_type" {
    default = "t3.micro"
}

variable "ami_id" {
    default = "ami-0220d79f3f480ecf5"
}

variable "sg_ids" {
    default = ["sg-02085ed09f42d7ef6"]
}

variable "tags" {
    default = {
        Name = "def-tag" 
    }
}