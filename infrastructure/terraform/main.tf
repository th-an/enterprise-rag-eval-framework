terraform {
  required_version = ">= 1.5"
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
  }
}

provider "aws" {
  region = var.region
}

# VPC
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"
  name    = "${var.project}-vpc"
  cidr    = "10.0.0.0/16"
  azs     = ["${var.region}a", "${var.region}b"]
  public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnets = ["10.0.11.0/24", "10.0.12.0/24"]
  enable_nat_gateway = true
}

# Vector DB — pgvector on RDS Postgres
resource "aws_db_instance" "vector_db" {
  identifier     = "${var.project}-vectordb"
  engine         = "postgres"
  engine_version = "16"
  instance_class = "db.t4g.medium"
  allocated_storage = 100
  db_name        = "vectordb"
  username       = var.db_username
  password       = var.db_password
  vpc_security_group_ids = [aws_security_group.db.id]
  db_subnet_group_name   = aws_db_subnet_group.db.name
  backup_retention_period = 7
  deletion_protection     = true
  tags = { Project = var.project, PII = "false" }
}

resource "aws_db_subnet_group" "db" {
  name       = "${var.project}-db-subnet"
  subnet_ids = module.vpc.private_subnets
}

resource "aws_security_group" "db" {
  name   = "${var.project}-db-sg"
  vpc_id = module.vpc.vpc_id
  ingress {
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = [module.vpc.vpc_cidr_block]
  }
}

# Immutable audit log bucket (Art 12)
resource "aws_s3_bucket" "audit_log" {
  bucket = "${var.project}-audit-ai-decisions"
}

resource "aws_s3_bucket_object_lock_configuration" "audit_lock" {
  bucket = aws_s3_bucket.audit_log.id
  rule { default_retention { mode = "COMPLIANCE", days = 2555 } }
}

resource "aws_s3_bucket_versioning" "audit_versioning" {
  bucket = aws_s3_bucket.audit_log.id
  versioning_configuration { status = "Enabled" }
}

# EKS (orchestrator + API)
module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"
  cluster_name    = "${var.project}-eks"
  cluster_version = "1.29"
  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets
  eks_managed_node_groups = {
    main = { instance_types = ["t3.medium"], min_size = 2, max_size = 6 }
  }
}

output "audit_bucket" { value = aws_s3_bucket.audit_log.bucket }
output "db_endpoint"  { value = aws_db_instance.vector_db.endpoint }
