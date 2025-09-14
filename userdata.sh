#!/bin/bash
yum update -y
amazon-linux-extras install docker -y
service docker start
usermod -aG docker ec2-user

# Run Strapi with SQLite (for testing)
docker run -d -p 1337:1337 strapi/strapi
