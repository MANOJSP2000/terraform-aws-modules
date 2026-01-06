resource "aws_instance" "this" {
ami = var.ami
instance_type = var.instance_type
subnet_id = var.subnet_id
vpc_security_group_ids = var.security_groups
associate_public_ip_address = true
key_name = var.key_name
iam_instance_profile = var.iam_profile
user_data = var.user_data


root_block_device {
volume_type = "gp3"
volume_size = 20
}


lifecycle {
create_before_destroy = true
}


tags = var.tags
}