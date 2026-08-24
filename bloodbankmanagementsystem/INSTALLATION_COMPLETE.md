# Blood Bank Management System - Complete Installation Guide

## 📋 Prerequisites

### Required Software:
1. **Visual Studio 2019 or later**
2. **MySQL Server 5.7 or higher**
3. **.NET Framework 4.7.2**
4. **IIS Express** (included with Visual Studio)

---

## 🔧 Step-by-Step Installation

### Step 1: Install MySQL Packages

Open NuGet Package Manager Console and run:

```powershell
Install-Package MySql.Data -Version 8.0.33
Install-Package QRCoder -Version 1.4.3
Install-Package ZXing.Net -Version 0.16.9
```

Or install via NuGet Package Manager UI:
- Right-click project → Manage NuGet Packages
- Search and install each package

---

### Step 2: Create Database

#### Option A: Using MySQL Command Line
```bash
mysql -u root -p < Database/Schema.sql
```

#### Option B: Using MySQL Workbench
1. Open MySQL Workbench
2. Connect to your MySQL server
3. File → Open SQL Script → Select `Database/Schema.sql`
4. Execute the script (Ctrl+Shift+Enter)

#### Verify Database Creation
```sql
SHOW DATABASES;
USE BloodBankDB;
SHOW TABLES;
SELECT * FROM Users;
```

You should see 5 default users created.

---

### Step 3: Update Connection String

Open `Web.config` and update the connection string if needed:

```xml
<connectionStrings>
  <add name="BloodBankConnection" 
       connectionString="Server=localhost;Database=BloodBankDB;Uid=root;Pwd=YOUR_PASSWORD;CharSet=utf8;" 
       providerName="MySql.Data.MySqlClient" />
</connectionStrings>
```

Replace `YOUR_PASSWORD` with your MySQL root password.

---

### Step 4: Add Files to Project

#### Method 1: Reload Project (Recommended)
1. Close Visual Studio
2. Reopen the solution
3. Build → Rebuild Solution
4. Files should be automatically included

#### Method 2: Manual Addition
If files aren't automatically included:

1. **Add App_Code Files**:
   - Right-click `App_Code` folder → Add → Existing Item
   - Select all `.cs` files in App_Code folder:
     - DBHelper.cs
     - UserManager.cs
     - BarcodeHelper.cs
     - PatientManager.cs

2. **Add Reception Files**:
   - Right-click project → Add → New Folder → "Reception"
   - Right-click Reception → Add → Existing Item
   - Select:
     - RegisterPatient.aspx (and .cs, .designer.cs)
     - ReceptionDashboard.aspx (and .cs, .designer.cs)

3. **Add Other Role Folders**:
   - Admin (AdminDashboard.aspx)
   - Doctor (DoctorDashboard.aspx)
   - Nurse (NurseDashboard.aspx)
   - LabTech (LabTechDashboard.aspx)

4. **Add Root Files**:
   - Login.aspx
   - Dashboard.aspx

---

### Step 5: Build and Run

1. **Clean Solution**: Build → Clean Solution
2. **Rebuild**: Build → Rebuild Solution
3. **Fix any errors** (usually namespace or reference issues)
4. **Run**: Press F5 or click the green play button

---

## ✅ Post-Installation Verification

### Test Login
Try logging in with each role:

| Role | Username | Password |
|------|----------|----------|
| Admin | admin | Pass@123 |
| Doctor | doctor1 | Pass@123 |
| Nurse | nurse1 | Pass@123 |
| Lab Technician | labtech1 | Pass@123 |
| Receptionist | reception1 | Pass@123 |

### Test Patient Registration
1. Login as **reception1**
2. Navigate to Register Patient
3. Fill in the form
4. Submit → QR Code should be generated

---

## 🐛 Troubleshooting

### Problem: Parser Error "Could not load type"
**Solution**:
1. Close Visual Studio
2. Delete `bin` and `obj` folders
3. Reopen solution
4. Rebuild

### Problem: MySQL Connection Failed
**Solutions**:
- Check MySQL service is running
- Verify connection string password
- Test connection:
  ```sql
  mysql -u root -p
  ```

### Problem: QRCoder or ZXing.Net not found
**Solution**:
1. Tools → NuGet Package Manager → Package Manager Console
2. Run: `Update-Package -reinstall`

### Problem: 401.2 Access Denied
**Solution**:
- Already fixed in Web.config
- Ensure Login.aspx has anonymous access allowed

### Problem: Images/Barcode not displaying
**Solution**:
- Check System.Drawing reference
- Verify GDI+ permissions on server

---

## 🗂️ Project Structure

```
bloodbankmanagementsystem/
├── Login.aspx                    ← Entry point
├── Dashboard.aspx                ← General dashboard
├── Web.config                    ← Configuration
│
├── App_Code/                     ← Business logic
│   ├── DBHelper.cs              ← Database operations
│   ├── UserManager.cs           ← Authentication
│   ├── BarcodeHelper.cs         ← QR/Barcode generation
│   └── PatientManager.cs        ← Patient management
│
├── Database/
│   └── Schema.sql               ← Database schema
│
├── Admin/                        ← Admin pages
│   ├── AdminDashboard.aspx
│   └── Web.config
│
├── Doctor/                       ← Doctor pages
│   ├── DoctorDashboard.aspx
│   └── Web.config
│
├── Nurse/                        ← Nurse pages
│   ├── NurseDashboard.aspx
│   └── Web.config
│
├── LabTech/                      ← Lab Technician pages
│   ├── LabTechDashboard.aspx
│   └── Web.config
│
└── Reception/                    ← Reception pages
    ├── ReceptionDashboard.aspx
    ├── RegisterPatient.aspx     ← QR code generation
    └── Web.config
```

---

## 📊 Database Configuration

### Tables Created (10 total):
1. **Roles** - User roles
2. **Users** - System users
3. **Patients** - Patient records (with QR codes)
4. **Donors** - Blood donors (with barcodes)
5. **BloodGroups** - Blood types (A+, A-, etc.)
6. **BloodDonations** - Donation records (with barcodes)
7. **BloodRequests** - Blood requests
8. **BloodInventory** - Current stock
9. **BloodTransfusions** - Transfusion records
10. **MedicalReports** - Patient medical reports
11. **BloodComponents** - Blood component types
12. **DonationComponents** - Component tracking
13. **Appointments** - Donation appointments
14. **Notifications** - System notifications
15. **AuditLog** - Activity tracking

### Sample Data Inserted:
- 5 Roles
- 5 Default Users (one per role)
- 8 Blood Groups (A+, A-, B+, B-, AB+, AB-, O+, O-)
- 5 Blood Components
- Blood Inventory initialized

---

## 🔒 Security Configuration

### Authentication:
- **Mode**: Forms Authentication
- **Login URL**: ~/Login.aspx
- **Timeout**: 2880 minutes (48 hours)
- **Session Management**: Server-side sessions

### Authorization:
- **Global**: Deny anonymous users
- **Exceptions**: Login page, Content, Scripts folders
- **Folder-level**: Each role folder has own Web.config

### Password Policy:
- Default passwords: Pass@123
- **IMPORTANT**: Change passwords after first login in production

---

## 📱 Feature Status

### ✅ Implemented:
- [x] User authentication and authorization
- [x] Role-based dashboards
- [x] Database schema with QR/Barcode fields
- [x] Patient registration with QR code generation
- [x] Barcode/QR helper classes
- [x] Patient management
- [x] Audit logging

### 📝 To Be Implemented:
- [ ] Donor registration with barcode
- [ ] Blood donation workflow
- [ ] Lab testing workflow
- [ ] Blood request workflow
- [ ] Patient history viewing
- [ ] Inventory management
- [ ] Reports and analytics
- [ ] Barcode/QR scanning pages

See `COMPLETE_SYSTEM_GUIDE.md` for implementation details of remaining features.

---

## 🚀 Quick Start After Installation

### 1. First Login
- Navigate to: `https://localhost:44382/` (or your IIS Express URL)
- Login as **admin** / **Pass@123**

### 2. Register Test Patient
- Logout → Login as **reception1** / **Pass@123**
- Click "Register Patient" or navigate to `Reception/RegisterPatient.aspx`
- Fill form and submit
- QR Code will be generated and displayed

### 3. Explore Dashboards
- Login with different roles to see role-specific dashboards
- Each role has unique features and permissions

---

## 📖 Documentation Files

| File | Description |
|------|-------------|
| README.md | General documentation |
| SETUP_GUIDE.txt | Quick setup instructions |
| QUICK_START.md | Quick start guide |
| FIX_INSTRUCTIONS.txt | Common error fixes |
| COMPLETE_SYSTEM_GUIDE.md | Full system architecture |
| INSTALLATION_COMPLETE.md | This file - complete installation |

---

## 💡 Tips for Development

### Adding New Pages:
1. Create `.aspx` file
2. Add code-behind `.aspx.cs`
3. Add designer `.aspx.designer.cs`
4. Update `.csproj` file (or reload project)
5. Rebuild solution

### Testing Barcodes/QR Codes:
1. Use online barcode scanners for testing
2. Or use smartphone barcode scanner apps
3. Barcodes are Code128 format
4. QR codes contain pipe-delimited data

### Database Changes:
1. Modify `Schema.sql`
2. Drop and recreate database
3. Or write migration scripts for production

---

## 🆘 Support Resources

### If You Get Stuck:
1. Check error message carefully
2. Review `FIX_INSTRUCTIONS.txt`
3. Check `COMPLETE_SYSTEM_GUIDE.md` for architecture
4. Verify database connection
5. Check Visual Studio Error List

### Common Commands:
```powershell
# Rebuild solution
dotnet clean
msbuild /t:Rebuild

# Check MySQL
mysql -u root -p -e "SHOW DATABASES;"

# Verify packages
nuget list
```

---

## 📌 Important Notes

1. **Database Password**: Update in Web.config
2. **First Run**: May take time to compile
3. **QR/Barcode**: Requires package installation
4. **Production**: Change all default passwords
5. **Backup**: Regular database backups recommended

---

## ✨ Next Steps

After successful installation:

1. ✅ Test all login credentials
2. ✅ Register a test patient
3. ✅ Verify QR code generation
4. 📋 Implement remaining workflows (see COMPLETE_SYSTEM_GUIDE.md)
5. 🎨 Customize UI if needed
6. 🔒 Change default passwords
7. 🚀 Deploy to production server

---

**Installation Status**: ✅ Complete
**System Status**: 🟢 Ready for Development
**Next Action**: Implement remaining workflows

🩸 **Save Lives, Donate Blood** 🩸
