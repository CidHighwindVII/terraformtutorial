provider "aws" {
    region = "eu-north-1"
}

// string
variable "vpcname" {
    type = string
    default = "myvpc"
}

// number
variable "sshport" {
    type = number
    default = 22
}

// boolean
variable "enable" {
    default = true
}

// list
variable "mylist" {
    type = list(string)
    default = ["Value1", "Value2"]
}

// map
variable "mymap" {
    type = map
    default = {
        key1 = "Value1"
        key2 = "Value2"
    }
}

// input
// variable "inputname" {
//     type = string  
//     description = "Set the name of the vpc"
// }

// tuple
variable "mytuple" {
  type = tuple([string, number, string])
  default = [ "cats", 1, "dog" ]
}

// objects
variable "myobject" {
  type = object({
    name = string
    port = number
  })
  default = {
    name = "CL"
    port = 443
  }
}

resource "aws_vpc" "myvpc" {
  cidr_block="10.0.0.0/16"

  tags = {
    Name = var.vpcname // "${var.vpcname}" string interpolation
    // Name = var.mylist[0]
    // Name = var.mymap["key1"]
  }
}

// output
output "pvcid" {
    value = aws_vpc.myvpc.id
}