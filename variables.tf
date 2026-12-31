variable "aws_region" {
  type = string
  default = "us-east-2"
}
variable "ec2_type" {
  type = string
  default = "t3.micro"
}
variable "rds_type" {
  type = string
  default = "db.t3.micro"
}
