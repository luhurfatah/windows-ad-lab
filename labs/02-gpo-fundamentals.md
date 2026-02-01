# Lab 2: Group Policy Fundamentals

## Objective
In this lab, you will join a client machine to the domain and create your first Group Policies (GPOs) to control the user environment.

## Prerequisites
1. **Infrastructure**: Ensure `terraform apply` has been run again to create the **Client Instance**.
2. **Lab 1 Completion**: The Domain Controller must be active with DNS configured.

## Step 1: Prepare the Client Machine
1. RDP into the **Client Instance** (Client1).
   - Use the same Key/Password as DC initially (since it's the same KeyPair).
2. **Configure DNS**:
   - Open **Network Connections** (`ncpa.cpl`).
   - Right-click Ethernet > Properties > IPv4.
   - Set **Preferred DNS server** to the **Private IP of your DC** (e.g., `10.0.1.x`).
   - Click OK.
3. Open CMD and ping the domain: `ping corp.example.com`.
   - It should resolve to your DC's IP.

## Step 2: Join the Domain
1. Open **Server Manager** > **Local Server**.
2. Click the **Workgroup** name.
3. Click **Change**.
4. Select **Domain** and enter `corp.example.com`.
5. Enter credentials: `CORP\Administrator` and password.
6. Welcome message should appear. **Restart** the client.

## Step 3: Create "General Users" GPO (Wallpaper)
*Switch back to your Domain Controller (DC1).*

1. Open **Group Policy Management** (gpmc.msc).
2. Expand Forest > Domains > `corp.example.com` > `_Corp` > `Users`.
3. Right-click `Users` OU > **Create a GPO in this domain, and Link it here...**.
4. Name: `General-User-Config`.
5. Right-click the new GPO > **Edit**.
6. **Set a Wallpaper**:
   - Go to: `User Configuration > Policies > Administrative Templates > Desktop > Desktop`.
   - Double-click **Desktop Wallpaper**.
   - Enable it.
   - Wallpaper Name: `C:\Windows\Web\Wallpaper\Windows\img0.jpg` (or a network path if you created a share).
   - Style: **Fill**.
   - Click OK.

## Step 4: Create "Drive Map" GPO
1. In the same GPO Editor (`General-User-Config`).
2. Go to: `User Configuration > Preferences > Windows Settings > Drive Maps`.
3. Right-click > **New** > **Mapped Drive**.
4. Action: **Create**.
5. Location: `\\DC1\SYSVOL` (Just for testing, or create a real share).
6. Label: `CorpData`.
7. Drive Letter: `X:`.
8. Click OK.

## Step 5: Verify on Client
1. RDP into **Client1**.
2. Login as the created user: `jane.admin` (not local Admin!).
   - *Note: Ensure jane.admin is in "Remote Desktop Users" group via GPO or manual addition if RDP is blocked, or just user the Domain Admin for test.*
3. Open **Command Prompt**: `gpupdate /force`.
4. Checks:
   - Is Drive X: mapped?
   - Is the Wallpaper set? (Note: RDP sometimes hides wallpaper, check Personalization settings).
5. Run `gpresult /r` to see applied policies.
