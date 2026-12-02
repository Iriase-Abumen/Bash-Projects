bash-assignment#!/usr/bin/env

PROJECT="bash-assignment"

echo "Creating project environment..."

mkdir -p "$PROJECT"/{app,config,logs,backups,scripts}

touch "$PROJECT/logs/app.log"
touch "$PROJECT/config/app.conf"

echo "Project environment created successfully!"
