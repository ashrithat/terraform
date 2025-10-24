# modules/ec2/main.tf
resource "aws_instance" "servers" {
  for_each = var.instances_map

    ami                    = each.value.ami
    instance_type          = each.value.instance_type
    subnet_id              = each.value.subnet_id
    associate_public_ip_address = true
    
        tags = {
                Name = each.key
        }
}
  
