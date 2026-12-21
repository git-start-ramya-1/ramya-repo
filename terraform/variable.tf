variable "content" {
    description = "the content file"
    type = string   
    default = "hello world, new content"
  
}

variable "aws_access_key"{
    type = string
}

variable "aws_secret_key"{
    type = string
    sensitive = true
}

variable "aws_region"{
    type = string
}