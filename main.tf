terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
provider "aws" {
  region = var.aws_region
}
data "aws_vpc" "default" {
  default = true
}
data "aws_subnets" "default" {
  filter {
    name = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}
data "aws_ami" "ami" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-*-x86_64"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}
resource "aws_security_group" "ec2" {
  name_prefix = "terraform-ec2-"
  vpc_id = data.aws_vpc.default.id
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
resource "aws_instance" "server" {
  ami = data.aws_ami.ami.id
  instance_type = var.ec2_type
  subnet_id = sort(data.aws_subnets.default.ids)[0]
  vpc_security_group_ids = [aws_security_group.ec2.id]
  associate_public_ip_address = false
  metadata_options {
    http_tokens = "required"
  }
  root_block_device {
    encrypted = true
  }
  tags = { Name = "Terraform-Assignment-EC2" }
}
resource "aws_security_group" "database" {
  name_prefix = "terraform-rds-"
  vpc_id = data.aws_vpc.default.id
  ingress {
    from_port = 3306
    to_port = 3306
    protocol = "tcp"
    security_groups = [aws_security_group.ec2.id]
  }
}
resource "aws_db_subnet_group" "database" {
  name = "terraform-assignment-db-subnets"
  subnet_ids = data.aws_subnets.default.ids
}
resource "aws_db_instance" "mysql" {
  identifier = "terraform-assignment-mysql"
  engine = "mysql"
  instance_class = var.rds_type
  allocated_storage = 20
  storage_type = "gp3"
  storage_encrypted = true
  db_name = "assignmentdb"
  username = "dbadmin"
  manage_master_user_password = true
  db_subnet_group_name = aws_db_subnet_group.database.name
  vpc_security_group_ids = [aws_security_group.database.id]
  publicly_accessible = false
  multi_az = false
  skip_final_snapshot = true
  backup_retention_period = 0
}
resource "aws_s3_bucket" "storage" {
  bucket_prefix = "terraform-assignment-"
  tags = { Name = "Terraform-Assignment-S3" }
}
resource "aws_s3_bucket_public_access_block" "storage" {
  bucket = aws_s3_bucket.storage.id
  block_public_acls = true
  block_public_policy = true
  ignore_public_acls = true
  restrict_public_buckets = true
}
