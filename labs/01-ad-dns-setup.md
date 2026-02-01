# Lab 1: Active Directory Domain Services & DNS Setup

## Objective
In this lab, you will configure a Windows Server 2022 instance as the first Domain Controller (DC) in a new Active Directory Forest. You will also configure basic DNS zones and creating a structured Organizational Unit (OU) hierarchy.

## Prerequisites
1. **Terraform Applied**: Ensure you have run `terraform apply` and the distinct resources are created.
2. **Connectivity**: Retrieve the Public IP and Private Key from the Terraform outputs (`terraform output`).
   - Decrypt the Administrator password using the PEM file.

## Step 1: Connect to the Server
1. Open your RDP client (Remote Desktop Connection).
2. Connect to the **Public IP** of the DC.
3. Username: `Administrator`.
4. Password: [Decrypted Password from Terraform].

## Step 2: Install AD DS Role
1. Open **Server Manager** (it usually opens automatically).
2. Click **Manage** > **Add Roles and Features**.
3. Click **Next** until you reach **Server Roles**.
4. Check **Active Directory Domain Services**.
   - Click **Add Features** when prompted.
5. Click **Next** through Features and AD DS content.
6. Click **Install**.
7. *Wait for installation to complete. Do NOT close the window yet.*

## Step 3: Promote to Domain Controller
1. In the notification flag (top right of Server Manager), click **Promote this server to a domain controller**.
2. Select **Add a new forest**.
3. Root domain name: `corp.example.com` (or your choice). Click **Next**.
4. **Domain Controller Options**:
   - Forest/Domain functional level: **Windows Server 2016**.
   - Ensure **DNS Server** and **Global Catalog (GC)** are checked.
   - Enter a DSRM Password (e.g., `Passw0rd123!`). REMEMBER THIS.
5. Click **Next** past DNS Options (warning is normal).
6. NetBIOS name: `CORP` (Auto-populated).
7. Paths: Default.
8. **Prerequisites Check**: Wait for it to pass (green check).
9. Click **Install**.
10. The server will **restart automatically**.

## Step 4: Verification & DNS
1. Reconnect via RDP after 5-10 minutes.
   - **Login**: `CORP\Administrator` (You are now a Domain Admin!).
2. Open **Tools** > **DNS**.
3. Expand `DC1` > `Forward Lookup Zones` > `corp.example.com`.
   - Verify you see `_msdcs`, `_sites`, `_tcp`, `_udp` folders (SRV records).
4. **Reverse Lookup Zone**:
   - Right-click **Reverse Lookup Zones** > **New Zone**.
   - Primary Zone > IPv4.
   - Network ID: `10.0.0` (First 3 octets of your Subnet/VPC).
   - Finish.

## Step 5: Create OU Structure
1. Open **Tools** > **Active Directory Users and Computers (ADUC)**.
2. Right-click the domain (`corp.example.com`) > **New** > **Organizational Unit**.
   - Name: `_Corp` (Underscore keeps it at the top).
3. Inside `_Corp`, create sub-OUs:
   - `Computers`
     - `Workstations`
     - `Servers`
   - `Users`
     - `Admins`
     - `Employees`
   - `Groups`
     - `Security`
     - `Distribution`

## Step 6: Create an Admin User
1. In `_Corp\Users\Admins`, right-click > **New** > **User**.
2. First Name: `Jane`, Logon Name: `jane.admin`.
3. Password: `Passw0rd123!`.
4. Right-click the new user > **Properties** > **Member Of**.
5. Add `Domain Admins`.

> [!SUCCESS]
> You now have a functional Domain Controller and a clean structure ready for Policy application!
