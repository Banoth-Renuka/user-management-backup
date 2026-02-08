#!/bin/bash

# ===============================
# User Management & Backup Script
# ===============================

# Check for root privileges
if [[ $EUID -ne 0 ]]; then
    echo "Please run this script as root (use sudo)."
    exit 1
fi

while true
do
echo "-----------------------------------"
echo " User Management & Backup Menu"
echo "-----------------------------------"
echo "1. Add User"
echo "2. Delete User"
echo "3. Modify User Shell"
echo "4. Create Group"
echo "5. Backup Directory"
echo "6. Exit"
echo "-----------------------------------"
read -p "Choose an option: " choice

case $choice in

1)
    read -p "Enter username: " username
    if id "$username" &>/dev/null; then
        echo "User already exists!"
    else
        useradd -m "$username"
        echo "User $username created successfully."
    fi
    ;;

2)
    read -p "Enter username to delete: " username
    if id "$username" &>/dev/null; then
        userdel -r "$username"
        echo "User $username deleted successfully."
    else
        echo "User does not exist."
    fi
    ;;

3)
    read -p "Enter username: " username
    read -p "Enter new shell (e.g., /bin/bash): " shell
    if id "$username" &>/dev/null; then
        usermod -s "$shell" "$username"
        echo "User shell updated successfully."
    else
        echo "User does not exist."
    fi
    ;;

4)
    read -p "Enter group name: " groupname
    if getent group "$groupname" > /dev/null; then
        echo "Group already exists!"
    else
        groupadd "$groupname"
        echo "Group $groupname created successfully."
    fi
    ;;

5)
    read -p "Enter directory to backup: " dir
    if [ -d "$dir" ]; then
        timestamp=$(date +%Y%m%d_%H%M%S)
        backupname="backup_$timestamp.tar.gz"
        tar -czvf "$backupname" "$dir"
        echo "Backup created: $backupname"
    else
        echo "Directory does not exist."
    fi
    ;;

6)
    echo "Exiting..."
    exit 0
    ;;

*)
    echo "Invalid option. Try again."
    ;;

esac
done
