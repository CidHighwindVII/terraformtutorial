provider "aws" {
    region = "eu-north-1"
}


variable "servernames" {
    type = list(string)
    default = ["dev", "test", "prod"]
}

module "ec2" {
  source = "./ec2"
  // count = 3 => depreciated
  for_each = toset(var.servernames)
}