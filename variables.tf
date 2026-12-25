# VPC variables

variable "vpc_cidr_block" {}
variable "vpc_region" {}

variable "name_prefix" {}

variable "autocreate_public_subnet_cidr" {}
variable "autocreate_private_subnet_cidr" {}

variable "public_subnet_count" {}
variable "private_subnet_count" {}

variable "manual_public_subnet_cidr" {}
variable "manual_private_subnet_cidr" {}

variable "ssh_to_port" {}
variable "ssh_from_port" {}
variable "ssh_access_ips" {}

# DB variables
variable "db_name" {}

variable "db_engine" {}
variable "db_engine_version" {}

variable "db_user" {}
variable "db_password" {}

variable "db_instance_class" {}
variable "db_storage" {}

# Load Balancer Variables
variable "lb_tg_health_check_interval" {}

variable "lb_tg_healthy_threshold" {}
variable "lb_tg_unhealthy_threshold" {}

variable "lb_target_port" {}
variable "lb_target_protocol" {}

variable "lb_listener_port" {}
variable "lb_listener_protocol" {}

# Compute Variables
variable "k3s_instance_count" {}
variable "k3s_instance_type" {}


variable "key_name" {}

variable "k3s_instance_volume_size" {}