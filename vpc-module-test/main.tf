module "vpc" {
    source = "../vpc-module"

    project = var.project
    environment = var.environment
    vpc_tags = var.vpc_tags
    vpc_cidr = var.vpc_cidr
    public_subnet_cidr = var.public_subnet_cidr
    private_subnet_cidr = var.private_subnet_cidr
    database_subnet_cidr = var.database_subnet_cidr
}