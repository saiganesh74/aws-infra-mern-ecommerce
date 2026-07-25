terraform {
    required_version = ">= 1.5.0"
    required_providers {
        aws = { 
            source = "hasicorp/aws"
            version = "~>6.0"    
        }
    }
}

provider "aws" {
    region = "ap-south-2"
    
    default_tags ={
        Project = "MERN-ECOMMERCE"
        Environment= "Development"
        ManagedBy = "Terraform"
        Owner = "Sai ganesh"
    }
}
