variable "region" {
  type    = string
  default = "ap-northeast-2"
}

variable "vpc_id" {
  type    = string
  default = "vpc-02edaddbf1185f417"
}

variable "public_subnet_id" {
  type    = list(any)
  default = ["subnet-009b98b84d3c8e4fd", "subnet-0f1aeefa77f1be7e3"]
}

variable "private_subnet_id" {
  type    = list(any)
  default = ["subnet-0003ddb5aa6394e31", "subnet-06c1c7460eb7ab71d"]
}
