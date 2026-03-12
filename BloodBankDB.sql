


CREATE DATABASE BloodBankDB;
GO
USE BloodBankDB;
GO



CREATE TABLE Donor (
    DonorID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Gender CHAR(1) CHECK(Gender IN ('M','F')),
    DateOfBirth DATE NOT NULL,
    BloodType VARCHAR(3) NOT NULL,
    Phone VARCHAR(15),
    Email VARCHAR(100),
    LastDonationDate DATE
);

CREATE TABLE Hospital (
    HospitalID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Location NVARCHAR(100),
    Phone VARCHAR(15),
    Email VARCHAR(100)
);

CREATE TABLE BloodUnit (
    UnitID INT IDENTITY(1,1) PRIMARY KEY,
    BloodType VARCHAR(3) NOT NULL,
    Quantity INT NOT NULL,
    DonationDate DATE NOT NULL,
    ExpiryDate DATE NOT NULL,
    DonorID INT NOT NULL,
    HospitalID INT NOT NULL,
    FOREIGN KEY (DonorID) REFERENCES Donor(DonorID),
    FOREIGN KEY (HospitalID) REFERENCES Hospital(HospitalID)
);

CREATE TABLE BloodRequest (
    RequestID INT IDENTITY(1,1) PRIMARY KEY,
    HospitalID INT NOT NULL,
    BloodType VARCHAR(3) NOT NULL,
    Quantity INT NOT NULL,
    RequestDate DATE NOT NULL DEFAULT GETDATE(),
    Status VARCHAR(20) NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (HospitalID) REFERENCES Hospital(HospitalID)
);

CREATE TABLE DonationHistory (
    DonationID INT IDENTITY(1,1) PRIMARY KEY,
    DonorID INT NOT NULL,
    UnitID INT NOT NULL,
    DonationDate DATE NOT NULL,
    FOREIGN KEY (DonorID) REFERENCES Donor(DonorID),
    FOREIGN KEY (UnitID) REFERENCES BloodUnit(UnitID)
);

CREATE TABLE Notification (
    NotificationID INT IDENTITY(1,1) PRIMARY KEY,
    DonorID INT NOT NULL,
    Message NVARCHAR(200),
    DateSent DATETIME DEFAULT GETDATE(),
    Status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (DonorID) REFERENCES Donor(DonorID)
);

CREATE TABLE Staff (
    StaffID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Role NVARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    HireDate DATE
);

CREATE TABLE Patient (
    PatientID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100),
    Gender CHAR(1) CHECK(Gender IN ('M','F')),
    DateOfBirth DATE,
    BloodType VARCHAR(3)
);

CREATE TABLE BloodDonationEvent (
    EventID INT IDENTITY(1,1) PRIMARY KEY,
    EventName NVARCHAR(100),
    EventDate DATE,
    Location NVARCHAR(100),
    StaffID INT,
    FOREIGN KEY (StaffID) REFERENCES Staff(StaffID)
);

CREATE TABLE BloodDonationEventParticipation (
    ParticipationID INT IDENTITY(1,1) PRIMARY KEY,
    EventID INT,
    DonorID INT,
    UnitID INT,
    FOREIGN KEY (EventID) REFERENCES BloodDonationEvent(EventID),
    FOREIGN KEY (DonorID) REFERENCES Donor(DonorID),
    FOREIGN KEY (UnitID) REFERENCES BloodUnit(UnitID)
);

CREATE TABLE BloodStockHistory (
    HistoryID INT IDENTITY(1,1) PRIMARY KEY,
    UnitID INT,
    Quantity INT,
    ChangeDate DATETIME DEFAULT GETDATE(),
    ChangeType VARCHAR(50),
    FOREIGN KEY (UnitID) REFERENCES BloodUnit(UnitID)
);

CREATE TABLE EmergencyRequest (
    EmergencyID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT,
    HospitalID INT,
    BloodType VARCHAR(3),
    Quantity INT,
    RequestDate DATETIME DEFAULT GETDATE(),
    Status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (HospitalID) REFERENCES Hospital(HospitalID)
);

CREATE TABLE DonationCertificate (
    CertificateID INT IDENTITY(1,1) PRIMARY KEY,
    DonorID INT,
    UnitID INT,
    IssueDate DATE DEFAULT GETDATE(),
    FOREIGN KEY (DonorID) REFERENCES Donor(DonorID),
    FOREIGN KEY (UnitID) REFERENCES BloodUnit(UnitID)
);

CREATE TABLE Billing (
    BillID INT IDENTITY(1,1) PRIMARY KEY,
    HospitalID INT,
    Amount DECIMAL(10,2),
    BillDate DATE DEFAULT GETDATE(),
    Status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (HospitalID) REFERENCES Hospital(HospitalID)
);

CREATE TABLE ActivityLog (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    StaffID INT,
    Action NVARCHAR(200),
    ActionDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (StaffID) REFERENCES Staff(StaffID)
);



CREATE TABLE BloodTestResults (
    TestID INT IDENTITY(1,1) PRIMARY KEY,
    UnitID INT NOT NULL,
    HIV BIT DEFAULT 0,
    Hepatitis BIT DEFAULT 0,
    BloodCount VARCHAR(50),
    TestDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (UnitID) REFERENCES BloodUnit(UnitID)
);

CREATE TABLE Appointments (
    AppointmentID INT IDENTITY(1,1) PRIMARY KEY,
    DonorID INT NOT NULL,
    AppointmentDate DATETIME NOT NULL,
    Status VARCHAR(20) DEFAULT 'Scheduled',
    StaffID INT,
    FOREIGN KEY (DonorID) REFERENCES Donor(DonorID),
    FOREIGN KEY (StaffID) REFERENCES Staff(StaffID)
);

CREATE TABLE Role (
    RoleID INT IDENTITY(1,1) PRIMARY KEY,
    RoleName NVARCHAR(50) NOT NULL
);

CREATE TABLE StaffRole (
    StaffID INT,
    RoleID INT,
    PRIMARY KEY(StaffID, RoleID),
    FOREIGN KEY (StaffID) REFERENCES Staff(StaffID),
    FOREIGN KEY (RoleID) REFERENCES Role(RoleID)
);

CREATE TABLE Permission (
    PermissionID INT IDENTITY(1,1) PRIMARY KEY,
    PermissionName NVARCHAR(100) NOT NULL
);

CREATE TABLE RolePermission (
    RoleID INT,
    PermissionID INT,
    PRIMARY KEY(RoleID, PermissionID),
    FOREIGN KEY (RoleID) REFERENCES Role(RoleID),
    FOREIGN KEY (PermissionID) REFERENCES Permission(PermissionID)
);

CREATE TABLE DonorFeedback (
    FeedbackID INT IDENTITY(1,1) PRIMARY KEY,
    DonorID INT NOT NULL,
    FeedbackText NVARCHAR(200),
    Rating INT CHECK(Rating BETWEEN 1 AND 5),
    FeedbackDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (DonorID) REFERENCES Donor(DonorID)
);

CREATE TABLE ReportsArchive (
    ReportID INT IDENTITY(1,1) PRIMARY KEY,
    ReportName NVARCHAR(100),
    ReportType NVARCHAR(50),
    GeneratedDate DATETIME DEFAULT GETDATE(),
    FilePath NVARCHAR(200)
);

CREATE TABLE InventoryAlertSettings (
    AlertID INT IDENTITY(1,1) PRIMARY KEY,
    BloodType VARCHAR(3) NOT NULL,
    MinQuantity INT NOT NULL
);

CREATE TABLE SystemChangeLogs (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    TableName NVARCHAR(100),
    RecordID INT,
    Action NVARCHAR(50),
    ActionDate DATETIME DEFAULT GETDATE(),
    StaffID INT,
    FOREIGN KEY (StaffID) REFERENCES Staff(StaffID)
);



CREATE TABLE BloodDemandForecast (
    ForecastID INT IDENTITY(1,1) PRIMARY KEY,
    BloodType VARCHAR(3),
    ForecastMonth INT,
    ForecastYear INT,
    PredictedQuantity INT,
    CreatedDate DATETIME DEFAULT GETDATE()
);

CREATE TABLE DonorHealthRecord (
    HealthID INT IDENTITY(1,1) PRIMARY KEY,
    DonorID INT,
    Weight DECIMAL(5,2),
    BloodPressure VARCHAR(20),
    HemoglobinLevel DECIMAL(4,2),
    ChronicDiseases NVARCHAR(200),
    RecordDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (DonorID) REFERENCES Donor(DonorID)
);

CREATE TABLE PredictiveAlert (
    AlertID INT IDENTITY(1,1) PRIMARY KEY,
    BloodType VARCHAR(3),
    AlertMessage NVARCHAR(200),
    AlertDate DATETIME DEFAULT GETDATE(),
    Status VARCHAR(20) DEFAULT 'Pending'
);

CREATE TABLE AIRecommendations (
    RecommendationID INT IDENTITY(1,1) PRIMARY KEY,
    DonorID INT,
    RecommendationText NVARCHAR(200),
    GeneratedDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (DonorID) REFERENCES Donor(DonorID)
);

CREATE TABLE HistoricalReportsAnalysis (
    AnalysisID INT IDENTITY(1,1) PRIMARY KEY,
    ReportID INT,
    BloodType VARCHAR(3),
    Month INT,
    Year INT,
    UnitsUsed INT,
    UnitsDonated INT,
    AnalysisDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (ReportID) REFERENCES ReportsArchive(ReportID)
);


GO
CREATE VIEW BloodInventory AS
SELECT BloodType, SUM(Quantity) AS TotalQuantity
FROM BloodUnit
GROUP BY BloodType;
GO


GO
CREATE PROCEDURE AddBloodUnit
    @DonorID INT,
    @HospitalID INT,
    @BloodType VARCHAR(3),
    @Quantity INT,
    @DonationDate DATE,
    @ExpiryDate DATE
AS
BEGIN
    INSERT INTO BloodUnit (BloodType, Quantity, DonationDate, ExpiryDate, DonorID, HospitalID)
    VALUES (@BloodType,@Quantity,@DonationDate,@ExpiryDate,@DonorID,@HospitalID);

    UPDATE Donor
    SET LastDonationDate = @DonationDate
    WHERE DonorID = @DonorID;

    INSERT INTO BloodStockHistory(UnitID, Quantity, ChangeType)
    VALUES (SCOPE_IDENTITY(), @Quantity, 'Added');
END;
GO

GO
CREATE TRIGGER DeductBloodOnRequest
ON BloodRequest
AFTER INSERT
AS
BEGIN
    DECLARE @RequestID INT, @Type VARCHAR(3), @Qty INT, @HospitalID INT;
    SELECT @RequestID=RequestID, @Type=BloodType, @Qty=Quantity, @HospitalID=HospitalID FROM inserted;

    UPDATE BloodUnit
    SET Quantity = Quantity - @Qty
    WHERE BloodType=@Type AND HospitalID=@HospitalID AND Quantity >= @Qty;

    INSERT INTO ActivityLog(StaffID, Action)
    VALUES (NULL, 'Blood deducted for RequestID ' + CAST(@RequestID AS NVARCHAR));
END;
GO