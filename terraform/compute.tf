# --- AMI ---
data "aws_ami" "windows_server" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["Windows_Server-2022-English-Full-Base-*"]
  }
}

# --- Key Pair ---
resource "tls_private_key" "lab_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "lab_key" {
  key_name   = "${var.project_name}-Key"
  public_key = tls_private_key.lab_key.public_key_openssh
}

resource "local_file" "private_key" {
  content         = tls_private_key.lab_key.private_key_pem
  filename        = "${path.module}/${var.project_name}-Key.pem"
  file_permission = "0400"
}

# --- EC2 Instance (Domain Controller) ---
resource "aws_instance" "dc1" {
  ami           = data.aws_ami.windows_server.id
  instance_type = var.instance_type
  key_name      = aws_key_pair.lab_key.key_name
  subnet_id     = aws_subnet.public.id

  vpc_security_group_ids = [aws_security_group.lab_sg.id]

  # Add a secondary EBS volume for Data/NTFS Permission labs if needed, 
  # or just use the root volume. Let's add a small one for "Disk Management" practice.
  # But user said "remove generic stuff", focusing on AD. 
  # So maybe skip extra disk unless really needed for AD (SYSVOL separation).
  # I'll stick to just root for simplicity unless requested.

  tags = {
    Name = "${var.project_name}-DC1"
    Role = "DomainController"
  }
}

# --- Client Instance (Member Server) ---
resource "aws_instance" "client1" {
  ami           = data.aws_ami.windows_server.id
  instance_type = var.instance_type
  key_name      = aws_key_pair.lab_key.key_name
  subnet_id     = aws_subnet.public.id

  vpc_security_group_ids = [aws_security_group.lab_sg.id]

  tags = {
    Name = "${var.project_name}-Client1"
    Role = "MemberServer"
  }
}

# --- Second Domain Controller (DC2) ---
resource "aws_instance" "dc2" {
  ami           = data.aws_ami.windows_server.id
  instance_type = var.instance_type
  key_name      = aws_key_pair.lab_key.key_name
  subnet_id     = aws_subnet.public.id

  vpc_security_group_ids = [aws_security_group.lab_sg.id]

  tags = {
    Name = "${var.project_name}-DC2"
    Role = "DomainController"
  }
}
