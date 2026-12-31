# TravelMemory on AWS with Terraform and Ansible

DevOps assignment by **Pushpendra Singh (P Singh)**, GitHub [mcapusp](https://github.com/mcapusp), for Hero Vired.

Terraform creates the AWS infrastructure. Ansible sets up two Ubuntu servers and deploys the
[TravelMemory](https://github.com/UnpredictablePrashant/TravelMemory) MERN application.

![Architecture](architecture.png)

## Folders

| Path | What it does |
|------|--------------|
| `terraform/` | VPC, subnets, gateways, route tables, security groups, IAM role, two EC2 instances |
| `ansible/roles/common` | Updates, SSH hardening and firewall on both servers |
| `ansible/roles/database` | MongoDB with login and users |
| `ansible/roles/web` | Node.js, Nginx, Express backend and React frontend |
| `screenshots/` | Screenshots of the working application (added after the AWS deployment) |

## What you need

- An AWS account and an IAM user with an access key
- AWS CLI, Terraform 1.5 or newer, Ansible, Git
- Linux, macOS, or WSL on Windows (Ansible does not run directly on Windows).
  In WSL keep the project in your Linux home folder, not under `/mnt/c`.

> **Cost:** the NAT Gateway and the public IPs are charged per hour. Run `terraform destroy` when you finish.

## Step 1: AWS login and SSH key

```bash
aws configure
aws sts get-caller-identity
ssh-keygen -t ed25519 -f ~/.ssh/travelmemory-key -N ""
```

## Step 2: Create the infrastructure

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
curl https://checkip.amazonaws.com        # put this IP with /32 in terraform.tfvars
terraform init
terraform validate
terraform plan
terraform apply
terraform output
```

Terraform also writes `ansible/inventory.ini` with the server addresses.

## Step 3: Set up the servers and deploy

```bash
cd ../ansible
ansible-galaxy collection install -r requirements.yml
cp vault.example.yml group_vars/all/vault.yml
nano group_vars/all/vault.yml             # set two strong passwords
ansible-vault encrypt group_vars/all/vault.yml

ansible web -m ping --ask-vault-pass      # web server first, so its SSH key is saved
ansible all -m ping --ask-vault-pass
ansible-playbook site.yml --ask-vault-pass
```

Open the `application_url` from `terraform output` in a browser.

## Step 4: Check

```bash
curl http://WEB_PUBLIC_IP/health
# expected: {"status":"ok","db":"connected"}
```

## Step 5: Delete everything

```bash
cd ../terraform
terraform destroy
```

## If something fails

| Problem | What to check |
|---------|---------------|
| SSH to the web server times out | Your internet IP may have changed. Update `my_ip` and run `terraform apply` again. |
| `ansible all -m ping` fails for `db-server` only | Run the ping for `web` first. The database is reached through the web server. |
| `/health` does not answer | On the web server: `sudo journalctl -u travelmemory -n 50` |
| Backend cannot log in to MongoDB | The password in `vault.yml` was changed after the users were created. Use the old one again. |
