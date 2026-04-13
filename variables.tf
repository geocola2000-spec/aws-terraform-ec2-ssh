variable "region" {
  description = "region dove creeremo le risorse"
  type = string
}

variable "vpc_cidr" {
  description = "cidr block per la vpc"
  type = string
}

variable "subnet_pubblica" {
  type = string
}

variable "subnet_privata" {
  type = string
}

variable "ami" {
  description = "AMI-ID per l'istanza ec2"
  type = string
}

variable "instance_type" {
  description = "tipo di istanza (t3.micro)"
  type = string
}