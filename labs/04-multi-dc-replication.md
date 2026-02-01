# Lab 4: Multi-DC Architecture & Replication

## Objective
Simulate a real-world enterprise by adding a second Domain Controller, configuring Sites, and managing Replication.

## Prerequisites
1. **Infrastructure**: `terraform apply` to create **DC2**.
2. **Context**: DC1 is up and running as the Primary DC.

## Step 1: Prepare DC2
1. RDP into **DC2**.
2. **Configure DNS**:
   - Set Preferred DNS to **DC1 Private IP**.
   - Set Alternate DNS to **127.0.0.1** (once it becomes a DC, it looks at itself).
3. Open Server Manager, install **Active Directory Domain Services**.

## Step 2: Promote DC2 (Join Existing Domain)
1. Click **Promote this server to a domain controller**.
2. Select **Add a domain controller to an existing domain**.
3. Domain: `corp.example.com`.
4. Credentials: click **Change** > Enter `CORP\Administrator`.
5. Click **Next**.
6. **Site Selection**: Default-First-Site-Name (we will change this later).
7. Type DSRM Password.
8. **Replicate from**: Any domain controller (or specifically DC1).
9. Finishing the wizard and **Restart**.

## Step 3: Verify & Manage Replication
1. Log into **DC1** or **DC2**.
2. Open PowerShell (Admin).
3. Run: `repadmin /replsummary`
   - You should see both DCs with "0 fails".
4. Run: `repadmin /showrepl`
   - Shows detailed replication partners.

## Step 4: Configure Sites & Subnets
*Simulate DC2 being in a different office.*

1. Open **Active Directory Sites and Services** (`dssite.msc`).
2. Right-click **Sites** > **New Site**.
   - Name: `Branch-Office`.
   - Link: `DEFAULTIPSITELINK`.
3. **Move DC2**:
   - Expand `Default-First-Site-Name` > `Servers`.
   - Right-click **DC2** > **Move** > `Branch-Office`.
4. **Create Subnets**:
   - Right-click **Subnets** > **New Subnet**.
   - Prefix: `10.0.2.0/24` (Hypothetically, if we had a second subnet).
   - Select Site: `Branch-Office`.
   - *Note: Since our lab is all in one VPC subnet, this is for demonstration. Real traffic will still flow, but AD thinks it's separate.*

## Step 5: FSMO Roles
*Flexible Single Master Operation roles are critical.*

1. Check Roles:
   - `netdom query fsmo` (All should be on DC1).
2. **Transfer a Role** (e.g., RID Master) to DC2:
   - PowerShell:
     ```powershell
     Move-ADDirectoryServerOperationMasterRole -Identity DC2 -OperationMasterRole RIDMaster
     ```
   - Press `Y` to confirm.
3. Verify: `netdom query fsmo`.
4. **Move it back** (Best practice: keep them together unless specific design requires split).

> [!SUCCESS]
> You have built a multi-site, multi-DC enterprise environment!
