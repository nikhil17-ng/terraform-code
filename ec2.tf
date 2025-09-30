

# Launch EC2 instance using existing key pair
resource "aws_instance" "terraformid1" {
  ami                         = "--"  # Update for your region
  count = 2
  instance_type               = "t3.medium"
  key_name                    = "finance"   # Replace with your existing key name
  subnet_id                   = aws_subnet.main.id         # Reference the subnet from your VPC file
  vpc_security_group_ids      = [aws_security_group.ssh.id] # Reference your security group
  associate_public_ip_address = true                        # Assign public IP for SSH

  tags = {
    Name = "Terraform"
  }
}
