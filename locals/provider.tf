terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "6.16.0"
        }
    }
    
    backend "s3" {
        bucket = "pavi-localvars-demo"
        key = "local-demo-terraform-state"
        region = "us-east-1"
        use_lockfile = true
        encrypt = true

    }
}

provider "aws" {
    region = "us-east-1"
}