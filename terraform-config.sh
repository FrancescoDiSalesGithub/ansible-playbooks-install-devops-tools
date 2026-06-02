#!/bin/bash

currentDirectory=$(pwd)

echo "insert the destination path: "
read destinationPath

echo "insert terraform version"
read terraformVersion


terraformVersionTemplate="terraform_{TERRAFORM_VERSION}_linux_amd64.zip"
terraformVersionStable=$(echo $terraformVersionTemplate | sed "s|{TERRAFORM_VERSION}|$terraformVersion|g") 

mainFile=$currentDirectory/playbooks/roles/terraform/vars/main.yml

sed "s|^destinationPath:.*|destinationPath: $destinationPath|g" -i $mainFile
sed "s|^terraformVersion:.*|terraformVersion: $terraformVersion|g" -i $mainFile
sed "s|^terraformPackage:.*|terraformPackage: $terraformVersionStable|g" -i $mainFile
