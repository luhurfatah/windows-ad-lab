# Active Directory & GPO Mastery Lab on AWS

This repository contains Infrastructure as Code (Terraform) and Step-by-Step Lab Guides to master Windows Active Directory, DNS, Group Policy, and Enterprise Architecture.

## Prerequisites
- AWS Account (Free Tier may not suffice for long-running Windows instances).
- Terraform installed.
- RDP Client.

## Architecture

```mermaid
graph LR
    Internet[Internet] --> IGW[Internet Gateway]
    IGW --> VPC[VPC 10.0.0.0/16]
    
    VPC --> DC1[DC1 - Primary Domain Controller]
    VPC --> DC2[DC2 - Secondary Domain Controller]
    VPC --> Client1[Client1 - Member Server]
    
    DC1 <-->|AD Replication| DC2
    Client1 -->|Domain Join & DNS| DC1
```

## Modules

### 1. Infrastructure Setup
Navigate to `terraform/` and run:
```bash
terraform init
terraform apply
```
This provisions:
- **VPC/Network**: 10.0.0.0/16
- **DC1**: Primary Domain Controller (Windows Server 2022)
- **Client1**: Workstation/Member Server
- **DC2**: Secondary Domain Controller

### 2. Lab Guides
Follow the guides in `labs/` sequentially:

| Lab | Topic | Description |
|-----|-------|-------------|
| [Lab 1](labs/01-ad-dns-setup.md) | **AD DS & DNS** | Promote DC, Configure Zones, Create Users/OUs. |
| [Lab 2](labs/02-gpo-fundamentals.md) | **GPO Basics** | Domain Join, Wallpaper, Drive Maps. |
| [Lab 3](labs/03-advanced-gpo.md) | **Advanced GPO** | Security Filtering, WMI, Software Deployment (MSI). |
| [Lab 4](labs/04-multi-dc-replication.md) | **Multi-DC** | Replication, Sites & Services, FSMO Roles. |

## Cost Management
**IMPORTANT**: Run `terraform destroy` when you are finished to avoid AWS charges for EC2 instances.


DC1: xrd7bjmD8Mh1%h(yY%d*-FMLR@2saElq