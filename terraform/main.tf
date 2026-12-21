terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
     azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
  backend "s3" {
    bucket = "ramya-bucket-devops"
    key = "terraform-dev.tfstate"
    region = "eu-north-1"
    
  }
}

provider "aws" {
  # Configuration options
  access_key = var.aws_access_key
  secret_key = var.aws.secret_key
  region = var.aws_region

}



provider "azurerm" {
  # Configuration options
}


resource "local_file" "example" {
    content = var.content
    filename = "${path.module}/hello.txt"
}
