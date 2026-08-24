# Blood Bank Management System

A comprehensive ASP.NET Web Forms application for managing blood bank operations with role-based access control.

## Features

### Role-Based Access Control
- **Admin**: Complete system management, user management, reports
- **Doctor**: Request blood, view blood inventory, manage patients
- **Nurse**: View donors, donations, and blood requests
- **Lab Technician**: Blood testing, sample processing, inventory updates
- **Receptionist**: Donor registration, scheduling donations

### Core Functionality
- User authentication and authorization
- Blood inventory management
- Donor registration and management
- Blood donation tracking
- Blood request management
- Audit logging
- Real-time statistics dashboard

## Technology Stack
- **Framework**: ASP.NET Web Forms (.NET Framework 4.7.2)
- **Database**: MySQL
- **Frontend**: Bootstrap 5, Custom CSS
- **Language**: C#

## Database Setup

### Prerequisites
- MySQL Server installed and running
- MySQL root password: `App@dmin123` (or update in Web.config)

### Steps

1. **Open MySQL Command Line or MySQL Workbench**

2. **Execute the database schema**:
   ```bash
   mysql -u root -p < Database/Schema.sql
   ```
   Or manually execute the SQL file located at `Database/Schema.sql`

3. **Verify database creation**:
   ```sql
   SHOW DATABASES;
   USE BloodBankDB;
   SHOW TABLES;
   ```

### Database Structure
- **Roles**: User roles (Admin, Doctor, Nurse, Lab Technician, Receptionist)
- **Users**: System users with authentication
- **Donors**: Blood donor information
- **BloodGroups**: Blood type reference data (A+, A-, B+, B-, AB+, AB-, O+, O-)
- **BloodInventory**: Current blood stock levels
- **BloodDonations**: Donation records and tracking
- **BloodRequests**: Blood request management
- **AuditLog**: System activity logging

## Installation

### 1. Install Required NuGet Packages

```bash
Install-Package MySql.Data -Version 8.0.33
Install-Package MySql.Data.EntityFramework -Version 8.0.33
```

Or add via NuGet Package Manager in Visual Studio.

### 2. Update Connection String

Edit `Web.config` if your MySQL configuration is different:

```xml
<connectionStrings>
  <add name="BloodBankConnection" 
       connectionString="Server=localhost;Database=BloodBankDB;Uid=root;Pwd=YOUR_PASSWORD;CharSet=utf8;" 
       providerName="MySql.Data.MySqlClient" />
</connectionStrings>
```

### 3. Build and Run

1. Open the solution in Visual Studio
2. Build the solution (Ctrl+Shift+B)
3. Run the application (F5)

## Default Login Credentials

After running the database schema, use these credentials to login:

| Role | Username | Password |
|------|----------|----------|
| Admin | admin | Pass@123 |
| Doctor | doctor1 | Pass@123 |
| Nurse | nurse1 | Pass@123 |
| Lab Technician | labtech1 | Pass@123 |
| Receptionist | reception1 | Pass@123 |

## Project Structure

```
bloodbankmanagementsystem/
├── Admin/              # Admin dashboard and pages
│   └── AdminDashboard.aspx
├── Doctor/             # Doctor dashboard and pages
│   └── DoctorDashboard.aspx
├── Nurse/              # Nurse dashboard and pages
│   └── NurseDashboard.aspx
├── LabTech/            # Lab Technician pages
│   └── LabTechDashboard.aspx
├── Reception/          # Reception pages
│   └── ReceptionDashboard.aspx
├── App_Code/           # Core business logic
│   ├── DBHelper.cs     # Database operations
│   └── UserManager.cs  # User authentication
├── Database/           # Database scripts
│   └── Schema.sql      # Database schema
├── Content/            # CSS files
├── Scripts/            # JavaScript files
├── Login.aspx          # Login page
├── Dashboard.aspx      # General dashboard
└── Web.config          # Application configuration
```

## Usage Guide

### For Administrators
1. Login with admin credentials
2. Access complete system dashboard
3. Manage users, donors, and view reports
4. Monitor blood inventory levels
5. View system audit logs

### For Doctors
1. Login with doctor credentials
2. View blood inventory availability
3. Request blood for patients
4. Track blood request status

### For Nurses
1. Login with nurse credentials
2. View donor information
3. Access blood donation records
4. View blood requests

### For Lab Technicians
1. Login with lab technician credentials
2. Process blood samples
3. Update test results
4. Manage blood inventory

### For Receptionists
1. Login with receptionist credentials
2. Register new donors
3. Schedule blood donation appointments
4. View donor information

## Security Features
- Forms authentication
- Role-based authorization
- Password-protected user accounts
- Session management
- Audit logging for all activities
- SQL injection prevention using parameterized queries

## Troubleshooting

### Database Connection Issues
- Verify MySQL service is running
- Check connection string in Web.config
- Ensure database BloodBankDB exists
- Verify MySQL user credentials

### Login Issues
- Clear browser cache and cookies
- Verify database has been initialized with default users
- Check if Forms authentication is properly configured

### Permission Errors
- Ensure App_Code folder has proper permissions
- Verify IIS/IIS Express has access to the database

## Future Enhancements
- Blood donation campaign management
- SMS/Email notifications
- Advanced reporting and analytics
- Blood donation history tracking
- Emergency blood request alerts
- Mobile responsive design improvements

## License
This project is created for educational and management purposes.

## Support
For issues or questions, please refer to the documentation or contact the system administrator.

---
**Blood Bank Management System v1.0**
*Save Lives, Donate Blood*
