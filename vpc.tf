# vpc

resource "aws_vpc" "vpc1" {
  cidr_block       = "10.0.0.0/16"

  tags = {
  Name = "${var.client_name}-igw1"
  
  Managed_by = "terraform"
  }
}


# internet gateway

resource "aws_internet_gateway" "igw-1" {
  vpc_id = aws_vpc.vpc1.id

  tags = {
  Name = "${var.client_name}-igw1"
  
  Managed_by = "terraform"
  }
}
# public subnet1

resource "aws_subnet" "public_subnet1" {
  vpc_id     = aws_vpc.vpc1.id
  cidr_block = "10.0.1.0/24"

  tags = {
  Name = "${var.client_name}-pbsn1"
  
  Managed_by = "terraform"
  }
}

# private subnet1

resource "aws_subnet" "private_subnet1" {
  vpc_id     = aws_vpc.vpc1.id
  cidr_block = "10.0.2.0/24"

  tags = {
  Name = "${var.client_name}-prsn1"
  
  Managed_by = "terraform"
  }
}
# public rt1

resource "aws_route_table" "public_rt1" {
  vpc_id = aws_vpc.vpc1.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw-1.id
  }

  tags = {
  Name = "${var.client_name}-pbrt1"
  
  Managed_by = "terraform"
  }
}

# private rt1

resource "aws_route_table" "private_rt1" {
  vpc_id = aws_vpc.vpc1.id



  tags = {
  Name = "${var.client_name}-prrt1"
  
  Managed_by = "terraform"
  }
}
# public subnet1 association

resource "aws_route_table_association" "pub_sb1" {
  subnet_id = aws_subnet.public_subnet1.id
  route_table_id = aws_route_table.public_rt1.id
}

# private subnet1 association

resource "aws_route_table_association" "pri_sb1" {
  subnet_id = aws_subnet.private_subnet1.id
  route_table_id = aws_route_table.private_rt1.id
}

# sg1

resource "aws_security_group" "sg1" {
  vpc_id      = aws_vpc.vpc1.id

  ingress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    
  }


  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    
  }

  tags = {
  Name = "${var.client_name}-sg1"
  
  Managed_by = "terraform"
  }
}

 
# web1

resource "aws_instance" "web1" {
  ami           = "ami-0360c520857e3138f"
  instance_type = "t3.micro"
  key_name = "demo1"
  subnet_id = aws_subnet.public_subnet1.id
  associate_public_ip_address = true
  vpc_security_group_ids = [aws_security_group.sg1.id]

  tags = {
  Name = "${var.client_name}-web1"
  
  Managed_by = "terraform"
  }
}

#db1

resource "aws_instance" "db1" {
  ami           = "ami-0360c520857e3138f"
  instance_type = "t3.micro"
  key_name = "demo1"
  subnet_id = aws_subnet.private_subnet1.id
  vpc_security_group_ids = [aws_security_group.sg1.id]

  tags = {
  Name = "${var.client_name}-db1"
  
  Managed_by = "terraform"
  }
}

output "my_web1_public_ip" {
  value = aws_instance.web1.public_ip
}

output "my_web1_private_ip" {
  value = aws_instance.web1.private_ip
}

output "my_db1_private_ip" {
  value = aws_instance.db1.private_ip
}