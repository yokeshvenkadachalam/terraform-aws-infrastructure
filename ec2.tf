
# 1. Web Server EC2

resource "aws_instance" "terraform_web_1" {
  ami                         = var.my_ami
  instance_type               = var.my_instance_type
  subnet_id                   = aws_subnet.terraform_public_subnet_1.id
  key_name                    = "terraformkey"
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.terraform_security_group_1.id
  ]

  tags = {
    Name       = "${var.client_name}_Web_1"
    Managed_by = var.Managed_by
  }
}

# 2. Web Server Outputs

output "my_Terraform_EC2_public_ip" {
  value = aws_instance.terraform_web_1.public_ip
}

output "my_Terraform_EC2_id" {
  value = aws_instance.terraform_web_1.id
}


# 3. Database EC2

resource "aws_instance" "terraform_db" {
  ami           = var.my_ami
  instance_type = var.my_instance_type

  subnet_id = aws_subnet.terraform_private_subnet_1.id
  key_name = "terraformkey"

  vpc_security_group_ids = [
    aws_security_group.terraform_db_security_group_1.id
  ]

  associate_public_ip_address = false

  tags = {
    Name       = "${var.client_name}_db_1"
    Managed_by = var.Managed_by
  }
}

# 4. Database Outputs

output "terraform_db_private_ip" {
  value = aws_instance.terraform_db.private_ip
}

output "terraform_db_id" {
  value = aws_instance.terraform_db.id
}
