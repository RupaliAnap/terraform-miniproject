environment   = "prod"
project_name  = "myapp"
aws_region    = "ap-southeast-1"
vpc_cidr      = "10.2.0.0/16"
bucket_suffix = "assets-prod-rupali-20240101"

tags = {
  Owner      = "platform-team"
  CostCenter = "cc-prod-003"
  Terraform  = "true"
}

subnets = {
  "public-subnet-1"  = { cidr = "10.2.1.0/24", az = "ap-southeast-1a", is_public = true }
  "public-subnet-2"  = { cidr = "10.2.2.0/24", az = "ap-southeast-1b", is_public = true }
  "private-subnet-1" = { cidr = "10.2.3.0/24", az = "ap-southeast-1a", is_public = false }
  "private-subnet-2" = { cidr = "10.2.4.0/24", az = "ap-southeast-1b", is_public = false }
}

ec2_instances = {
  "web-server-1" = { ami_id = "ami-0df7a207adb9748c7", instance_type = "t3.micro", subnet_key = "public-subnet-1" }
  "web-server-2" = { ami_id = "ami-0df7a207adb9748c7", instance_type = "t3.micro", subnet_key = "public-subnet-2" }
}
