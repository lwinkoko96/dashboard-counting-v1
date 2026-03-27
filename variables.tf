###############################################
# Dashbaord-Counting-VPC
###############################################

variable "vpc_name" {
  description = "Name to be used on the Default VPC"
  type        = string
}

variable "vpc_cidr" {
  description = "(Optional) The IPv4 CIDR block for the VPC. CIDR can be explicitly set or it can be derived from IPAM using `ipv4_netmask_length` & `ipv4_ipam_pool_id`"
  type        = string
}

variable "vpc_tags" {
  description = "Additional tags for the VPC"
  type        = map(string)
  default     = {}
}

variable "region" {
  description = "Region where the resource(s) will be managed. Defaults to the region set in the provider configuration"
  type        = string
}

variable "azs" {
  description = "A list of availability zones names or ids in the region"
  type        = list(string)
  default     = []
}

###############################################
# Public Subnet for dashboard
###############################################

variable "public_subnet_for_dashboard" {
  description = "CIDR for public (dashboard) subnet"
  type        = string
}

variable "public_subnet_tags" {
  description = "Additional tags for the public subnets"
  type        = map(string)
  default     = {}
}

###############################################
# Private Subnet for dashboard
###############################################

variable "private_subnet_for_counting" {
  description = "A list of private subnets inside the VPC"
  type        = string
}

variable "private_subnet_tags" {
  description = "Additional tags for the private subnets"
  type        = map(string)
  default     = {}
}

###############################################
# NAT Gateway
###############################################

variable "enable_nat_gateway" {
  description = "Should be true if you want to provision NAT Gateways for each of your private networks"
  type        = bool
  default     = false
}

variable "single_nat_gateway" {
  description = "Should be true if you want to provision a single shared NAT Gateway across all of your private networks"
  type        = bool
  default     = false
}

###############################################
# Internet Gateway
###############################################

variable "create_igw" {
  description = "Controls if an Internet Gateway is created for public subnets and the related routes that connect them"
  type        = bool
  default     = true
}

variable "igw_tags" {
  description = "Additional tags for the internet gateway"
  type        = map(string)
  default     = {}
}

###############################################
# Security Group
###############################################

variable "create_security_group" {
  description = "Whether to create security group"
  type        = bool
  default     = false
}

variable "dashboard_sg_name" {
  description = "Name of security group for dashboard service"
  type        = string
}

variable "counting_sg_name" {
  description = "Name of security group for counting service"
  type        = string
}

###############################################
# Instance Type
###############################################

variable "instance_type" {
  description = "The type of instance to start"
  type        = string
}

###############################################
# Instance Names
###############################################

variable "dashboard_instance_name" {
  description = "Name for Dashboard EC2 Instance"
  type        = string
}

variable "counting_instance_name" {
  description = "Name for Counting EC2 Instance"
  type        = string
}