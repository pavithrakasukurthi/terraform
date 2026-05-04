module "bands" {
    source = "../instance-module"

    instance_type = var.instance_type
    ami_id = var.ami_id
    sg_ids = var.sg_ids
    tags = var.tags

}

output "public_ip" {
    value = module.bands.public_ip
}

output "private_ip" {
    value = module.bands.private_ip
}

output "instance_id" {
    value = module.bands.instance_id
}