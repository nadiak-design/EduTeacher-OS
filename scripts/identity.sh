
#!/bin/bash
# EduTeacher OS - Identity Configuration
set -e

# Mengubah nama distro
sed -i 's/^NAME=.*/NAME="EduTeacher OS"/' /etc/os-release

# Mengubah tampilan versi distro
sed -i 's/^VERSION=.*/VERSION="26.04.1 LTS (Resolute)"/' /etc/os-release

# Mengubah tampilan identitas distro
echo "Welcome to EduTeacher OS 26.04.1 LTS" > /etc/issue
echo "EduTeacher identity configuration completed."
