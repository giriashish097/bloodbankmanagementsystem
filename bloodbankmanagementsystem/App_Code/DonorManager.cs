using System;
using System.Data;
using MySql.Data.MySqlClient;

namespace bloodbankmanagementsystem
{
    /// <summary>
    /// Donor management operations
    /// </summary>
    public class DonorManager
    {
        /// <summary>
        /// Register new donor with barcode
        /// </summary>
        public static int RegisterDonor(string fullName, DateTime dob, string gender, int bloodGroupID,
            string phone, string email, string address, string city, string state, string zipCode,
            string idProofType, string idProofNumber, string medicalConditions, int registeredBy)
        {
            try
            {
                // Generate unique donor code
                string donorCode = BarcodeHelper.GenerateUniqueCode("DON");

                // Generate Barcode
                string barcode = BarcodeHelper.GenerateBarcode(donorCode);

                string query = @"INSERT INTO Donors (DonorCode, Barcode, FullName, DateOfBirth, Gender, BloodGroupID,
                               Phone, Email, Address, City, State, ZipCode, IDProofType, IDProofNumber,
                               MedicalConditions, RegisteredBy)
                               VALUES (@DonorCode, @Barcode, @FullName, @DOB, @Gender, @BloodGroupID,
                               @Phone, @Email, @Address, @City, @State, @ZipCode, @IDProofType, @IDProofNumber,
                               @MedicalConditions, @RegisteredBy);
                               SELECT LAST_INSERT_ID();";

                MySqlParameter[] parameters = {
                    new MySqlParameter("@DonorCode", donorCode),
                    new MySqlParameter("@Barcode", barcode),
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
                    new MySqlParameter("@IDProofType", idProofType ?? (object)DBNull.Value),
                    new MySqlParameter("@IDProofNumber", idProofNumber ?? (object)DBNull.Value),
                    new MySqlParameter("@MedicalConditions", medicalConditions ?? (object)DBNull.Value),
                    new MySqlParameter("@RegisteredBy", registeredBy)
                };

                return Convert.ToInt32(DBHelper.ExecuteScalar(query, parameters));
            }
            catch (Exception ex)
            {
                throw new Exception("Donor Registration Error: " + ex.Message);
            }
        }

        /// <summary>
        /// Get donor by code (from barcode scan)
        /// </summary>
        public static DataTable GetDonorByCode(string donorCode)
        {
            string query = @"SELECT d.*, bg.BloodGroup 
                           FROM Donors d
                           INNER JOIN BloodGroups bg ON d.BloodGroupID = bg.BloodGroupID
                           WHERE d.DonorCode = @DonorCode";

            MySqlParameter[] parameters = {
                new MySqlParameter("@DonorCode", donorCode)
            };

            return DBHelper.ExecuteQuery(query, parameters);
        }

        /// <summary>
        /// Get all donors
        /// </summary>
        public static DataTable GetAllDonors()
        {
            string query = @"SELECT d.DonorID, d.DonorCode, d.FullName, d.DateOfBirth, d.Gender,
                           bg.BloodGroup, d.Phone, d.Email, d.City, d.LastDonationDate,
                           d.TotalDonations, d.IsEligible, d.IsActive, d.RegisteredDate
                           FROM Donors d
                           INNER JOIN BloodGroups bg ON d.BloodGroupID = bg.BloodGroupID
                           ORDER BY d.RegisteredDate DESC";

            return DBHelper.ExecuteQuery(query);
        }

        /// <summary>
        /// Get donor donation history
        /// </summary>
        public static DataTable GetDonorHistory(int donorID)
        {
            string query = @"SELECT bd.DonationDate, bd.UnitsCollected, bd.Status, bg.BloodGroup,
                           u.FullName AS CollectedBy
                           FROM BloodDonations bd
                           INNER JOIN BloodGroups bg ON bd.BloodGroupID = bg.BloodGroupID
                           LEFT JOIN Users u ON bd.CollectedBy = u.UserID
                           WHERE bd.DonorID = @DonorID
                           ORDER BY bd.DonationDate DESC";

            MySqlParameter[] parameters = {
                new MySqlParameter("@DonorID", donorID)
            };

            return DBHelper.ExecuteQuery(query, parameters);
        }

        /// <summary>
        /// Check donor eligibility (must wait 3 months between donations)
        /// </summary>
        public static bool CheckEligibility(int donorID)
        {
            try
            {
                string query = @"SELECT LastDonationDate FROM Donors WHERE DonorID = @DonorID";
                MySqlParameter[] parameters = {
                    new MySqlParameter("@DonorID", donorID)
                };

                object result = DBHelper.ExecuteScalar(query, parameters);
                
                if (result == null || result == DBNull.Value)
                    return true; // Never donated, eligible

                DateTime lastDonation = Convert.ToDateTime(result);
                TimeSpan timeSince = DateTime.Now - lastDonation;

                // Must wait at least 90 days (3 months)
                return timeSince.TotalDays >= 90;
            }
            catch
            {
                return false;
            }
        }

        /// <summary>
        /// Update donor eligibility status
        /// </summary>
        public static void UpdateEligibility(int donorID, bool isEligible)
        {
            string query = "UPDATE Donors SET IsEligible = @IsEligible WHERE DonorID = @DonorID";
            MySqlParameter[] parameters = {
                new MySqlParameter("@IsEligible", isEligible),
                new MySqlParameter("@DonorID", donorID)
            };

            DBHelper.ExecuteNonQuery(query, parameters);
        }

        /// <summary>
        /// Search donors by multiple criteria
        /// </summary>
        public static DataTable SearchDonors(string barcode = "", string name = "", string bloodGroup = "")
        {
            string query = @"SELECT d.DonorID, d.DonorCode AS Barcode, d.FullName AS FirstName, '' AS LastName,
                           bg.BloodGroup, d.Phone, d.Email, d.LastDonationDate, d.TotalDonations, d.IsEligible
                           FROM Donors d
                           INNER JOIN BloodGroups bg ON d.BloodGroupID = bg.BloodGroupID
                           WHERE d.IsActive = 1";

            if (!string.IsNullOrEmpty(barcode))
                query += " AND d.DonorCode LIKE @Barcode";
            if (!string.IsNullOrEmpty(name))
                query += " AND d.FullName LIKE @Name";
            if (!string.IsNullOrEmpty(bloodGroup))
                query += " AND bg.BloodGroup = @BloodGroup";

            query += " ORDER BY d.RegisteredDate DESC LIMIT 100";

            MySqlParameter[] parameters = {
                new MySqlParameter("@Barcode", "%" + barcode + "%"),
                new MySqlParameter("@Name", "%" + name + "%"),
                new MySqlParameter("@BloodGroup", bloodGroup)
            };

            return DBHelper.ExecuteQuery(query, parameters);
        }

        /// <summary>
        /// Search donors
        /// </summary>
        public static DataTable SearchDonors(string searchTerm)
        {
            string query = @"SELECT d.DonorID, d.DonorCode, d.FullName, d.Phone, bg.BloodGroup, d.IsEligible
                           FROM Donors d
                           INNER JOIN BloodGroups bg ON d.BloodGroupID = bg.BloodGroupID
                           WHERE (d.FullName LIKE @Search OR d.DonorCode LIKE @Search OR d.Phone LIKE @Search)
                           AND d.IsActive = 1
                           LIMIT 50";

            MySqlParameter[] parameters = {
                new MySqlParameter("@Search", "%" + searchTerm + "%")
            };

            return DBHelper.ExecuteQuery(query, parameters);
        }

        /// <summary>
        /// Schedule appointment for donor
        /// </summary>
        public static int ScheduleAppointment(int donorID, DateTime appointmentDate, string notes, int scheduledBy)
        {
            string query = @"INSERT INTO Appointments (DonorID, AppointmentDate, AppointmentType, Notes, ScheduledBy)
                           VALUES (@DonorID, @AppointmentDate, 'Donation', @Notes, @ScheduledBy)";

            MySqlParameter[] parameters = {
                new MySqlParameter("@DonorID", donorID),
                new MySqlParameter("@AppointmentDate", appointmentDate),
                new MySqlParameter("@Notes", notes ?? (object)DBNull.Value),
                new MySqlParameter("@ScheduledBy", scheduledBy)
            };

            return DBHelper.ExecuteNonQuery(query, parameters);
        }
    }
}
