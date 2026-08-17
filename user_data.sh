#!/bin/bash
# user_data.sh
dnf update -y
dnf install -y httpd
systemctl enable httpd
systemctl start httpd

HOSTNAME=$(hostname)
cat > /var/www/html/index.html <<EOF
<html>
<head><title>Terraform 3-Tier Lab</title></head>
<body style="font-family: sans-serif; text-align:center; margin-top: 80px;">
  <h1>Terraform 3-Tier Lab</h1>
  <p>Server hostname: ${HOSTNAME}</p>
  <p>Deployed through Auto Scaling</p>
</body>
</html>
EOF