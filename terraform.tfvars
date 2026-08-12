
vpc_cidr = "10.0.0.0/16"

public_subnets = [
  "10.0.1.0/24",
  "10.0.2.0/24"
]

private_subnets = [
  "10.0.11.0/24",
  "10.0.12.0/24"
]

azs = [
  "ap-south-1a",
  "ap-south-1b"
]


web_ami_id = "ami-035827357e3c7e810"
web_instance_type = "t3.micro"
web_desired_capacity = 2
web_min_size = 1
web_max_size = 3



app_ami_id = "ami-035827357e3c7e810"
app_instance_type = "t3.micro"
app_desired_capacity = 2
app_min_size = 1
app_max_size = 3


allocated_storage = 20
storage_type = "gp3"

engine = "mysql"
engine_version = "8.0.43"

db_instance_class = "db.t3.micro"

db_name = "production"
db_username = "admin"
db_password = "Pass123"

multi_az = false
publicly_accessible = false
backup_retention_period = 0
deletion_protection = false
skip_final_snapshot = true
