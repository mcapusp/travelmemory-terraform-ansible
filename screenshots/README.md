# Screenshots

These screenshots are from the AWS deployment in the Mumbai region (`ap-south-1`). My own IP address is covered.

| File name | What it shows |
|---|---|
| `01-aws-login.png` | AWS user `terraform-user` and `terraform init` |
| `02-vpc.png` | VPC, subnets and route tables |
| `03-security-groups.png` | List of security groups |
| `03-security-groups-web.png` | Web server rules: HTTP for everyone, SSH only from my IP |
| `03-security-groups-db.png` | Database rules: MongoDB and SSH only from the web server |
| `04-terraform-apply.png` | Saved log of `terraform apply`: 26 resources added, with the outputs |
| `05-ec2-instances.png` | Two running EC2 instances |
| `06-ansible-ping.png` | Ansible connected to both servers |
| `07-ansible-playbook.png` | Start of a repeat playbook run |
| `07-ansible-playbook-result.png` | End of the same run: `failed=0`, and `changed=0` because everything was already set up |
| `08-home-page.png` | TravelMemory home page before the first trip |
| `09-add-trip.png` | Form for adding a new trip |
| `10-saved-trip.png` | Saved trip shown in the app |
| `11-health-check.png` | Health check of the app and database |
| `12-web-server.png` | Services running on the web server (Session Manager) |
| `13-db-server.png` | MongoDB running on the database server (Session Manager) |
