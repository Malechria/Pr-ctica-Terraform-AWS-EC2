terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-2"
}

variable "ambiente" {}
variable "ami_id" {}

module "vm" {
  source   = "./vm"
  
  ambiente = var.ambiente     
  ami_id   = var.ami_id       
}