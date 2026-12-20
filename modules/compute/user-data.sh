#!/bin/bash
set -euxo pipefail

# Install Nginx
dnf install -y nginx

# Deploy custom landing page
cat > /usr/share/nginx/html/index.html <<'EOF'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>AWS Infrastructure Automation</title>
    <style>
        body {
            background-color: #0f172a;
            color: white;
            font-family: Arial, sans-serif;
            text-align: center;
            padding: 80px;
        }
        h1 {
            color: #38bdf8;
        }
        .status {
            color: #22c55e;
            font-size: 22px;
        }
    </style>
</head>
<body>
    <h1>AWS Infrastructure Automation</h1>
    <h2>Terraform & GitHub Actions</h2>
    <p>GUVI DevOps - Project 03</p>
    <p>Developed by Lakshmi Prasath</p>
    <p class="status">Nginx Web Server Running Successfully</p>
</body>
</html>
EOF

# Enable and start Nginx
systemctl enable --now nginx