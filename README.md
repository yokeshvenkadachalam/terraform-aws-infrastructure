\# Terraform AWS Infrastructure



\## Project Overview



Provisioned AWS infrastructure using Terraform (Infrastructure as Code) on AWS Mumbai Region.



\## Architecture



\- \*\*Cloud Provider:\*\* AWS

\- \*\*Region:\*\* ap-south-1 (Mumbai)

\- \*\*VPC CIDR:\*\* 10.0.0.0/16



\### Network Configuration



| Component | Configuration |

|---|---|

| VPC | 10.0.0.0/16 |

| Public Subnet | 10.0.1.0/24 |

| Private Subnet | 10.0.2.0/24 |

| Web Server | EC2 in Public Subnet |

| Database Server | EC2 in Private Subnet |



\## AWS Resources



\- 1 VPC

\- 2 Subnets

\- 1 Internet Gateway

\- 2 Route Tables

\- 2 Route Table Associations

\- 2 Security Groups

\- 2 EC2 Instances



\## Technologies Used



\- AWS

\- Terraform

\- Infrastructure as Code (IaC)

\- VPC Networking

\- Amazon EC2

\- Security Groups

\- Windows PowerShell



\## Deployment



Initialize Terraform:



```bash

terraform init

```



Validate configuration:



```bash

terraform validate

```



Preview infrastructure changes:



```bash

terraform plan

```



Deploy infrastructure:



```bash

terraform apply

```



Destroy infrastructure when no longer required:



```bash

terraform destroy

```



\## Security



\- Terraform state files are excluded from Git.

\- AWS credentials are not stored in the repository.

\- Sensitive variable files are excluded.



\## Author



\*\*Yokesh V\*\*



\- GitHub: https://github.com/yokeshvenkadachalam/

\- LinkedIn: https://www.linkedin.com/in/yokeshvenkadachalam/

