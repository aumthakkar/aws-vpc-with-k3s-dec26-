locals {
  public_subnet_cidr  = [for i in range(0, 255, 2) : cidrsubnet(var.vpc_cidr_block, 8, i)]
  private_subnet_cidr = [for i in range(1, 255, 2) : cidrsubnet(var.vpc_cidr_block, 8, i)]
}

locals {
  public_subnet_cidr_block  = var.autocreate_public_subnet_cidr ? local.public_subnet_cidr : var.manual_public_subnet_cidr
  private_subnet_cidr_block = var.autocreate_private_subnet_cidr ? local.private_subnet_cidr : var.manual_private_subnet_cidr
}

locals {
  my_security_groups = {
    public = {
      name        = "${var.name_prefix}-public-security-group"
      description = "${var.name_prefix}-public-security-group"
      tags = {
        Name = "${var.name_prefix}-public-security-group"
      }
      ingress = {
        ssh = {
          from_port   = var.ssh_from_port
          to_port     = var.ssh_to_port
          cidr_blocks = [var.ssh_access_ips]
          protocol    = "tcp"
        }
        http = {
          from_port   = 80
          to_port     = 80
          cidr_blocks = [var.ssh_access_ips]
          protocol    = "tcp"
        }
        nginx = {
          from_port   = 8000
          to_port     = 8000
          cidr_blocks = ["0.0.0.0/0"]
          protocol    = "tcp"
        }
      }
    }
    rds = {
      name        = "${var.name_prefix}-db-security-group"
      description = "${var.name_prefix}-db-security-group"
      tags = {
        Name = "${var.name_prefix}-db-security-group"
      }
      ingress = {
        rds = {
          to_port     = 3306
          from_port   = 3306
          cidr_blocks = [var.vpc_cidr_block]
          protocol    = "tcp"
        }
      }
    }
  }
}