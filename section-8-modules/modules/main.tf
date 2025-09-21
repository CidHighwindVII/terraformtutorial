provider "aws" {
    region = "eu-north-1"
}

module "ec2module" {
    source = "./ec2"
    ec2name = "Name from Module"
}

output "module_output" {
  value = module.ec2module.instance_id
}

// remote modules https://registry.terraform.io/browse/modules