# User Management & Backup Script

## 📌 Project Overview
This project is a Bash shell script that automates:
- User creation, deletion, and modification
- Group creation
- Directory backup with compression

## 🛠 Requirements
- Linux OS (Ubuntu, Fedora, CentOS, etc.)
- Bash Shell
- Root privileges (sudo)

## 🚀 How to Use

### 1️⃣ Clone the Repository
```
git clone <your-repo-link>
cd user-management-backup
```

### 2️⃣ Make Script Executable
```
chmod +x user_manage.sh
```

### 3️⃣ Run the Script
```
sudo ./user_manage.sh
```

## 📂 Features
- Add new users
- Delete users
- Modify user shell
- Create groups
- Backup directories with timestamped archive

## 🔐 Security
- Script checks for root permissions before execution.
- Validates user and directory existence before operations.

## 📦 Example Backup Output
backup_YYYYMMDD_HHMMSS.tar.gz

## 👨‍💻 Author
Created as part of DevOps/Linux Administration practice project.
