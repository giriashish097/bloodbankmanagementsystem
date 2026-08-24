using System;
using System.Data;
using MySql.Data.MySqlClient;

namespace bloodbankmanagementsystem
{
    /// <summary>
    /// Patient management operations
    /// </summary>
    public class PatientManager
    {
        /// <summary>
        /// Register new patient with QR code
        /// </summary>
        public static int RegisterPatient(string fullName, DateTime dob, string gender, int bloodGroupID,
            string phone, string email, string address, string city, string state, string zipCode,
            string emergencyContact, string emergencyPhone, string medicalHistory, string allergies, int registeredBy)
        {
            try
            {
                // Generate unique patient code
                string patientCode = BarcodeHelper.GenerateUniqueCode("PAT");

                // Generate QR Code with patient information
                string qrData = $"PATIENT|{patientCode}|{fullName}|{phone}|{dob:yyyy-MM-dd}";
                string qrCode = BarcodeHelper.GenerateQRCode(qrData);

                string query = @"INSERT INTO Patients (PatientCode, QRCode, FullName, DateOfBirth, Gender, BloodGroupID,
                               Phone, Email, Address, City, State, ZipCode, EmergencyContact, EmergencyPhone,
                               MedicalHistory, Allergies, RegisteredBy)
                               VALUES (@PatientCode, @QRCode, @FullName, @DOB, @Gender, @BloodGroupID,
                               @Phone, @Email, @Address, @City, @State, @ZipCode, @EmergencyContact, @EmergencyPhone,
                               @MedicalHistory, @Allergies, @RegisteredBy);
                               SELECT LAST_INSERT_ID();";

                MySqlParameter[] parameters = {
                    new MySqlParameter("@PatientCode", patientCode),
                    new MySqlParameter("@QRCode", qrCode),
                    new MySqlParameter("@FullName", fullName),
                    new MySqlParameter("@DOB", dob),
                    new MySqlParameter("@Gender", gender),
                    new MySqlParameter("@BloodGroupID", bloodGroupID),
                    new MySqlParameter("@Phone", phone),
                    new MySqlParameter("@Email", email ?? (object)DBNull.Value),
                    new MySqlParameter("@Address", address ?? (object)DBNull.Value),
                    new MySqlParameter("@City", city ?? (object)DBNull.Value),
                    new MySqlParameter("@State", state ?? (object)DBNull.Value),
                    new MySqlParameter("@ZipCode", zipCode ?? (object)DBNull.Value),
                    new MySqlParameter("@EmergencyContact", emergencyContact ?? (object)DBNull.Value),
                    new MySqlParameter("@EmergencyPhone", emergencyPhone ?? (object)DBNull.Value),
                    new MySqlParameter("@MedicalHistory", medicalHistory ?? (object)DBNull.Value),
                    new MySqlParameter("@Allergies", allergies ?? (object)DBNull.Value),
                    new MySqlParameter("@RegisteredBy", registeredBy)
                };

                return Convert.ToInt32(DBHelper.ExecuteScalar(query, parameters));
            }
            catch (Exception ex)
            {
                throw new Exception("Patient Registration Error: " + ex.Message);
            }
        }

        /// <summary>
        /// Get patient by code (from QR scan)
        /// </summary>
        public static DataTable GetPatientByCode(string patientCode)
        {
            string query = @"SELECT p.*, bg.BloodGroup 
                           FROM Patients p
                           INNER JOIN BloodGroups bg ON p.BloodGroupID = bg.BloodGroupID
                           WHERE p.PatientCode = @PatientCode";

            MySqlParameter[] parameters = {
                new MySqlParameter("@PatientCode", patientCode)
            };

            return DBHelper.ExecuteQuery(query, parameters);
        }

        /// <summary>
        /// Get all patients
        /// </summary>
        public static DataTable GetAllPatients()
        {
            string query = @"SELECT p.PatientID, p.PatientCode, p.FullName, p.DateOfBirth, p.Gender,
                           bg.BloodGroup, p.Phone, p.Email, p.City, p.RegisteredDate, p.IsActive
                           FROM Patients p
                           INNER JOIN BloodGroups bg ON p.BloodGroupID = bg.BloodGroupID
                           ORDER BY p.RegisteredDate DESC";

            return DBHelper.ExecuteQuery(query);
        }

        /// <summary>
        /// Get patient history (transfusions, reports)
        /// </summary>
        public static DataTable GetPatientHistory(int patientID)
        {
            string query = @"SELECT t.TransfusionDate, t.UnitsTransfused, bg.BloodGroup, 
                           u.FullName AS AdministeredBy, t.Status, t.Reaction
                           FROM BloodTransfusions t
                           INNER JOIN BloodGroups bg ON t.BloodGroupID = bg.BloodGroupID
                           INNER JOIN Users u ON t.AdministeredBy = u.UserID
                           WHERE t.PatientID = @PatientID
                           ORDER BY t.TransfusionDate DESC";

            MySqlParameter[] parameters = {
                new MySqlParameter("@PatientID", patientID)
            };

            return DBHelper.ExecuteQuery(query, parameters);
        }

        /// <summary>
        /// Get patient medical reports
        /// </summary>
        public static DataTable GetPatientReports(int patientID)
        {
            string query = @"SELECT r.ReportID, r.ReportType, r.ReportDate, r.Diagnosis,
                           u.FullName AS DoctorName
                           FROM MedicalReports r
                           INNER JOIN Users u ON r.CreatedBy = u.UserID
                           WHERE r.PatientID = @PatientID
                           ORDER BY r.ReportDate DESC";

            MySqlParameter[] parameters = {
                new MySqlParameter("@PatientID", patientID)
            };

            return DBHelper.ExecuteQuery(query, parameters);
        }

        /// <summary>
        /// Add medical report for patient
        /// </summary>
        public static int AddMedicalReport(int patientID, string reportType, string diagnosis,
            string prescription, string labResults, string doctorNotes, int createdBy)
        {
            string query = @"INSERT INTO MedicalReports (PatientID, ReportType, Diagnosis, Prescription,
                           LabResults, DoctorNotes, CreatedBy)
                           VALUES (@PatientID, @ReportType, @Diagnosis, @Prescription, @LabResults,
                           @DoctorNotes, @CreatedBy)";

            MySqlParameter[] parameters = {
                new MySqlParameter("@PatientID", patientID),
                new MySqlParameter("@ReportType", reportType),
                new MySqlParameter("@Diagnosis", diagnosis ?? (object)DBNull.Value),
                new MySqlParameter("@Prescription", prescription ?? (object)DBNull.Value),
                new MySqlParameter("@LabResults", labResults ?? (object)DBNull.Value),
                new MySqlParameter("@DoctorNotes", doctorNotes ?? (object)DBNull.Value),
                new MySqlParameter("@CreatedBy", createdBy)
            };

            return DBHelper.ExecuteNonQuery(query, parameters);
        }

        /// <summary>
        /// Search patients
        /// </summary>
        public static DataTable SearchPatients(string searchTerm)
        {
            string query = @"SELECT p.PatientID, p.PatientCode, p.FullName, p.Phone, bg.BloodGroup
                           FROM Patients p
                           INNER JOIN BloodGroups bg ON p.BloodGroupID = bg.BloodGroupID
                           WHERE p.FullName LIKE @Search OR p.PatientCode LIKE @Search OR p.Phone LIKE @Search
                           AND p.IsActive = 1
                           LIMIT 50";

            MySqlParameter[] parameters = {
                new MySqlParameter("@Search", "%" + searchTerm + "%")
            };

            return DBHelper.ExecuteQuery(query, parameters);
        }
    }
}
