#data for amazon linux
data "aws_ami" "amazon_linux_2" {
    most_recent = true
  
    filter {
      name = "name"
      values = ["amzn2-ami-hvm-*-x86_64-ebs"]
    }
    owners = ["amazon"]
}

 
#create ec2 instances

//---
resource "aws_instance" "prometheus" {
  ami                    = data.aws_ami.amazon_linux_2.id
  instance_type          = var.aws_instance_type
  subnet_id              = aws_subnet.web-subnet.id
  vpc_security_group_ids = ["${aws_security_group.web-sg.id}"]
  key_name               = aws_key_pair.ec2_key.key_name
  user_data              = file("./scripts/prometheus_script.sh")

  tags = {
    owner   = "prometheus"
    Environment = "dev"
  }
}

resource "aws_instance" "grafana" {
  ami                    = data.aws_ami.amazon_linux_2.id
  instance_type          = var.aws_instance_type
  subnet_id              = aws_subnet.web-subnet.id
  vpc_security_group_ids = ["${aws_security_group.web-sg.id}"]
  key_name               = aws_key_pair.ec2_key.key_name
  user_data              = file("./scripts/grafana_script.sh")

    tags = {
    owner   = "grafana"
    Environment = "dev"
  }
}
resource "aws_instance" "client" {
  ami                    = data.aws_ami.amazon_linux_2.id
  instance_type          = var.aws_instance_type
  subnet_id              = aws_subnet.web-subnet.id
  vpc_security_group_ids = ["${aws_security_group.web-sg.id}"]
  key_name               = aws_key_pair.ec2_key.key_name
  user_data              = file("./scripts/client_script.sh")

    tags = {
    owner   = "client"
    Environment = "dev"
  }
}