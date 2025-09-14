provider "aws" {
  region = "ap-south-1" # Change to your AWS region
}

# Security Group
resource "aws_security_group" "strapi_sg" {
  name        = "strapi_sg22"
  description = "Allow SSH and Strapi ports"
  vpc_id      = "vpc-0cd7d836594800b6e" # Replace with your VPC ID

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 1337
    to_port     = 1337
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# EC2 Instance for Strapi
resource "aws_instance" "strapi" {
  ami                         = "ami-0b982602dbb32c5bd" # Amazon Linux 2 AMI for ap-south-1
  instance_type               = "t2.micro"
  subnet_id                   = "subnet-0b05da7df7ddf2603" # Replace with your subnet ID
  key_name                    = "alex"  # Replace with your key pair name
  vpc_security_group_ids       = [aws_security_group.strapi_sg.id]
  associate_public_ip_address  = true

  user_data = <<-EOF
#!/bin/bash
# Switch to root
sudo su

# Update packages
yum update -y

# Install Node.js 18 and Git
curl -fsSL https://rpm.nodesource.com/setup_18.x | bash -
yum install -y nodejs git

# Install Yarn globally
npm install -g yarn

# Install PM2 globally
npm install -g pm2

# Navigate to home and create Strapi app
cd /home/ec2-user
npx create-strapi-app my-project --quickstart --no-run

# Start Strapi with PM2
cd /home/ec2-user/my-project
pm2 start npm --name "strapi" -- run develop
pm2 save
pm2 startup systemd -u ec2-user --hp /home/ec2-user

# Install Nginx
yum install -y nginx
systemctl enable nginx
systemctl start nginx

# Configure Nginx as reverse proxy for Strapi
cat > /etc/nginx/conf.d/strapi.conf << EOL
server {
    listen 80;
    server_name _;

    location / {
        proxy_pass http://localhost:1337;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host \$host;
        proxy_cache_bypass \$http_upgrade;
    }
}
EOL

# Test and reload Nginx
nginx -t && systemctl restart nginx
EOF


  tags = {
    Name = "Strapi-Server2"
  }
}

# Output Public IP
output "ec2_public_ip" {
  value = aws_instance.strapi.public_ip
}
