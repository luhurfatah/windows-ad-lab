# Lab 3: Advanced Group Policy & Software Deployment

## Objective
Go beyond basic GPOs by mastering filtering, targeting, and software distribution—techniques essential for enterprise administration.

## Step 1: Security Filtering
*Objective: Apply a GPO only to a specific group, not everyone in the OU.*

1. Create a new Group: `HR_Users`. Add `jane.admin` to it.
2. Create a GPO: `HR-Restrictions`. Link it to `_Corp\Users`.
3. Select the GPO in GPMC.
4. Under **Security Filtering**:
   - Select `Authenticated Users` > **Remove** (Warning: This removes the Apply permission).
   - Click **Add** > `HR_Users`.
5. **Edit the GPO**:
   - User Configuration > Policies > Admin Templates > System > "Prevent access to the command prompt" > Enabled.
6. **Verify**:
   - Login as `jane.admin` (It should apply).
   - Login as another user (It should NOT apply).

## Step 2: WMI Filtering
*Objective: Apply a GPO only if the OS matches a query (e.g., Windows Server).*

1. In GPMC, right-click **WMI Filters** > **New**.
2. Name: `Servers Only`.
3. Query: `SELECT * FROM Win32_OperatingSystem WHERE ProductType = "3"` (3 = Server, 1 = Workstation).
4. Create a GPO: `Server-Baseline`. Link to `_Corp\Computers\Servers`.
5. at the bottom of the GPO Scope tab, select **WMI Filtering**: `Servers Only`.
6. This GPO will now *skip* any checking machine that isn't a Server.

## Step 3: Item-Level Targeting (Preferences)
*Objective: Map a drive ONLY if the user is in a specific group, without separate GPOs.*

1. Edit your previous `General-User-Config` GPO.
2. Go to Drive Maps (User Config > Preferences).
3. Right-click your `X:` drive > **Properties** > **Common** tab.
4. Check **Item-level targeting**.
5. Click **Targeting...**.
6. **New Item** > **Security Group**.
7. Select Group: `HR_Users`.
8. Validation: Now `X:` drive only maps for HR members, even though the GPO applies to everyone.

## Step 4: Software Deployment (MSI) via GPO
*The "Native" alternative to SCCM for simple deployments.*

1. **Prepare the Share**:
   - On DC1, create folder `C:\Deploy`.
   - Right-click > Sharing > Advanced Sharing > Share this folder.
   - Permissions: Everyone `Read`.
   - Download the **7-Zip MSI** (64-bit) (or Google Chrome Enterprise MSI) and place it there.
2. **Create GPO**:
   - Name: `Deploy-7Zip`. Link to `_Corp\Computers\Workstations`.
3. **Edit GPO**:
   - Go to: `Computer Configuration > Policies > Software Settings > Software installation`.
   - Right-click > **New** > **Package**.
   - **CRITICAL**: Browse via UNC Path (`\\DC1\Deploy\7z.msi`). Do NOT use local path (`C:\...`).
   - Select **Assigned**.
4. **Deploy**:
   - On Client1, run `gpupdate /force`.
   - It will say "Policy requires a restart". Type `Y` to restart.
   - During boot, you will see "Installing managed software 7-Zip...".
5. **Verify**:
   - Login. 7-Zip should be installed in Start Menu.
