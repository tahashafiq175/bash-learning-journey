#!/bin/bash

echo "Starting project setup..."

mkdir -p my-project/src
mkdir -p my-project/logs
mkdir -p my-project/config

touch my-project/src/app.txt
touch my-project/logs/application.log
touch my-project/config/application.conf

echo "Project setup completed!"

ls -R my-project
