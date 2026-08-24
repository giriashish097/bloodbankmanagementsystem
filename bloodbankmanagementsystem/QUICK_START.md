# Blood Bank Management System - Quick Start

## ⚠️ IMPORTANT: Fix Parser Error

If you're seeing **"Parser Error: Could not load type 'bloodbankmanagementsystem.Login'"**:

### Solution:
1. **Close Visual Studio** completely
2. **Reopen** the solution file
3. **Rebuild**: Press `Ctrl+Shift+B` or Build > Rebuild Solution
4. **Run**: Press `F5`

The error occurs because Visual Studio needs to reload the project to recognize new files.

---

## Setup Steps

### 1. Database Setup
```sql
-- In MySQL Command Line or Workbench
mysql -u root -p < Database/Schema.sql
```

Or execute `Database/Schema.sql` manually in MySQL Workbench.

### 2. Install NuGet Package
The project already references MySQL connector, but if needed:
```
Install-Package MySql.Data -Version 8.0.33
```

### 3. Update Connection String (if needed)
Edit `Web.config` line 11:
```xml
<add name="BloodBankConnection" 
     connectionString="Server=localhost;Database=BloodBankDB;Uid=root;Pwd=YOUR_PASSWORD;CharSet=utf8;" 
     providerName="MySql.Data.MySqlClient" />
```

### 4. Build and Run
- Press `F5` in Visual Studio
- Login page will open automatically

---

## Login Credentials

| Role | Username | Password |
|------|----------|----------|
| **Admin** | admin | Pass@123 |
| **Doctor** | doctor1 | Pass@123 |
| **Nurse** | nurse1 | Pass@123 |
| **Lab Technician** | labtech1 | Pass@123 |
| **Receptionist** | reception1 | Pass@123 |

---

## Project Structure

```
bloodbankmanagementsystem/
├── Login.aspx              ← Main login page
├── Dashboard.aspx          ← General dashboard
├── App_Code/
│   ├── DBHelper.cs        ← Database operations
│   └── UserManager.cs     ← User authentication
├── Admin/
│   └── AdminDashboard.aspx
├── Doctor/
│   └── DoctorDashboard.aspx
├── Nurse/
│   └── NurseDashboard.aspx
├── LabTech/
│   └── LabTechDashboard.aspx
├── Reception/
│   └── ReceptionDashboard.aspx
└── Database/
    └── Schema.sql         ← Database schema
```

---

## Features by Role

### 👨‍💼 Admin
- Complete system overview
- User management
- Donor management
- Blood inventory tracking
- Reports and analytics
- System audit logs

### 👨‍⚕️ Doctor
- Request blood for patients
- View blood inventory
- Track blood requests
- Patient management

### 👩‍⚕️ Nurse
- View donor information
- Access donation records
- View blood requests
- Patient care

### 🔬 Lab Technician
- Process blood samples
- Update test results
- Manage blood inventory
- Sample tracking

### 📋 Receptionist
- Register new donors
- Schedule donations
- Donor management
- Front desk operations

---

## Troubleshooting

### Problem: Parser Error
**Solution**: Close and reopen Visual Studio, then rebuild

### Problem: Cannot connect to database
**Solution**: 
- Check MySQL service is running
- Verify connection string password
- Ensure BloodBankDB database exists

### Problem: Login doesn't work
**Solution**:
- Verify database schema was executed
- Check Users table has data:
  ```sql
  SELECT * FROM Users;
  ```

### Problem: Build errors
**Solution**:
- Clean solution: Build > Clean Solution
- Rebuild: Build > Rebuild Solution
- Check all NuGet packages are restored

---

## Database Schema

The system creates these tables:
- **Roles** - User roles
- **Users** - System users
- **Donors** - Blood donors
- **BloodGroups** - Blood types (A+, A-, B+, B-, AB+, AB-, O+, O-)
- **BloodInventory** - Current blood stock
- **BloodDonations** - Donation records
- **BloodRequests** - Blood requests
- **AuditLog** - Activity logging

---

## Security Features
✅ Forms authentication  
✅ Role-based authorization  
✅ Session management  
✅ Password protection  
✅ SQL injection prevention  
✅ Audit logging  

---

## Next Steps

1. ✅ Complete database setup
2. ✅ Build and run application
3. ✅ Login as admin
4. Explore system features
5. Create test data
6. Test workflows

---

## Support Files
- `README.md` - Complete documentation
- `SETUP_GUIDE.txt` - Detailed setup instructions
- `FIX_INSTRUCTIONS.txt` - Parser error solutions
- `Database/Schema.sql` - Database schema

---

**Version**: 1.0  
**Framework**: ASP.NET Web Forms (.NET Framework 4.7.2)  
**Database**: MySQL  

🩸 **Save Lives, Donate Blood** 🩸
