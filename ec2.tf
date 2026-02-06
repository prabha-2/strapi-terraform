data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

resource "aws_instance" "strapi" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private[0].id
  vpc_security_group_ids = [aws_security_group.ec2.id]
  key_name               = var.key_name

  user_data = <<-EOF
#!/bin/bash
yum update -y
yum install -y docker
systemctl start docker
systemctl enable docker

until docker info >/dev/null 2>&1; do
  sleep 5
done

docker rm -f strapi || true

docker run -d \
  --name strapi \
  -p 1337:1337 \
  -e HOST=0.0.0.0 \
  -e PORT=1337 \
  -e NODE_ENV=production \
  strapi/strapi:4.15.4
EOF

  tags = {
    Name = "strapi-ec2"
  }
}