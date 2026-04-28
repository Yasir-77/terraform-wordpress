variable "instance_type" {
    type        = string
    default     = "t3.micro"
}

variable "ami" {
    type = string
    default = "ami-0d114020bf27f27cf"    
}

variable "aws_region"{
    type = string
    default = "eu-west-2"
}

variable "key_name" {
  description = "AWS key pair name"
  type        = string
}