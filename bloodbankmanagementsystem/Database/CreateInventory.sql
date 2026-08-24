USE BloodBankDB;

CREATE TABLE IF NOT EXISTS BloodInventory (
    InventoryID INT PRIMARY KEY AUTO_INCREMENT,
    DonationID INT NOT NULL,
    StorageLocation VARCHAR(100) NOT NULL,
    StorageTemperature DECIMAL(4,1),
    BagNumber VARCHAR(50),
    ExpiryDate DATE NOT NULL,
    Status ENUM('Available', 'Reserved', 'Issued', 'Expired', 'Discarded') DEFAULT 'Available',
    AddedBy INT,
    AddedDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    Notes TEXT,
    FOREIGN KEY (DonationID) REFERENCES BloodDonations(DonationID),
    FOREIGN KEY (AddedBy) REFERENCES Users(UserID)
);
