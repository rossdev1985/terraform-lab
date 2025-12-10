<<EOF
#!/bin/bash -ex
apt-get update
apt-get install -y docker.io
docker run -d -p 80:80 httpd:2.4-alpine
EOF