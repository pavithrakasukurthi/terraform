variable "project" {
    type = string
}

variable "environment" {
    type = string
}

variable "vpc_cidr" {
    type = string
}

variable "vpc_tags" {
    type = map 
    default = {}
}

variable "ig_tags" {
    type = map
    default = {}
}

variable "public_subnet_cidr" {
    type = list
}

variable "private_subnet_cidr" {
    type = list
}

variable "database_subnet_cidr" {
    type = list
}

variable "public_subnet_tags" {
    type = map
    default = {}
}

variable "private_subnet_tags" {
    type = map
    default = {}
}

variable "database_subnet_tags" {
    type = map
    default = {}
}

variable "public_routetable_tags" {
    type = map
    default = {}
}

variable "private_routetable_tags" {
    type = map
    default = {}
}

variable "database_routetable_tags" {
    type = map
    default = {}
}

variable "eip_tags" {
    type = map
    default = {}
}

variable "aws_nat_gateway_tags" {
    type = map
    default = {}
}

variable "is_peering_required" {
    type = bool
    default = true
}

variable "vpc_peering_tags" {
    type = map
    default = {}
}