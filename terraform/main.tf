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
    bucket = "ramya-terraform-b1"
    key = "terraform-dev.tfstate"
    region = "ap-south-1"
    
  }
}

provider "aws" {
  # Configuration options
  region = "ap-south-1"

}



provider "azurerm" {
  # Configuration options
}


resource "local_file" "example" {
    content = var.content
    filename = "${path.module}/hello.txt"
}
