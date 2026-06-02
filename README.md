# ansible-playbooks-install-devops-tools
Collection of playbooks to download and install devops tools 

# summary
* Prerequisites
* how to add a new inventory
* how to edit terraform configurations
* how to launch the playbooks

# Prerequisites

you need on your servers:

* a debian based distro
* sudo user with NOPASSWD enabled on the servers
* launch the playbooks as the same user from the remote system (example: if client has userx the servers must have userx)

# how to add a new inventory
Launch the **newinventory.sh** using the bash:
```
bash newinventory.sh
```

Insert the name of the inventory you want. Check on your directory inside the folder inventories there should be a sub-directory with the name you passed in the script

# how to edit terraform configurations

Launch the **terraform-config.sh** using the bash:
```
bash terraform-config.sh
```

Insert the destination path and the version of terraform you want to download. If you want to do manually check the directory **playbooks/roles/terraform/vars**


# how to launch the playbooks
use the inventory you have in the inventories folder and then pass one playbook you are interested in:
```
ansible-playbook -i inventories/mynewinventory/inventory.ini playbooks/playbook-terraform.yml

```
