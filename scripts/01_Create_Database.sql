-- =============================================
-- Account Management Database Creation Script
-- Version: 1.0
-- Date: October 16, 2025
-- Description: Creates all tables, indexes, and constraints for the Account Management application
-- =============================================

-- Create the database
CREATE DATABASE AccountManagement;
GO

USE AccountManagement;
GO

-- =============================================
-- 1. Users Table
-- =============================================
CREATE TABLE Users (
    UserID INT PRIMARY KEY IDENTITY(1,1),
    Email NVARCHAR(255) UNIQUE NOT NULL,
    FirstName NVARCHAR(100) NOT NULL,
    LastName NVARCHAR(100) NOT NULL,
    PasswordHash NVARCHAR(255) NOT NULL,
    Salt NVARCHAR(255) NOT NULL,
    IsActive BIT DEFAULT 1,
    EmailVerified BIT DEFAULT 0,
    TwoFactorEnabled BIT DEFAULT 0,
    TwoFactorSecret NVARCHAR(255) NULL,
    CreatedAt DATETIME2 DEFAULT GETUTCDATE(),
    UpdatedAt DATETIME2 DEFAULT GETUTCDATE(),
    LastLoginAt DATETIME2 NULL,
    FailedLoginAttempts INT DEFAULT 0,
    AccountLockedUntil DATETIME2 NULL,
    PreferredLanguage NVARCHAR(10) DEFAULT 'en',
    TimeZone NVARCHAR(50) DEFAULT 'UTC'
);

-- =============================================
-- 2. Categories Table
-- =============================================
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    CategoryName NVARCHAR(100) NOT NULL,
    Description NVARCHAR(500) NULL,
    Color NVARCHAR(7) NULL, -- Hex color code
    IconName NVARCHAR(50) NULL,
    SortOrder INT DEFAULT 0,
    CreatedAt DATETIME2 DEFAULT GETUTCDATE(),
    UpdatedAt DATETIME2 DEFAULT GETUTCDATE(),
    CONSTRAINT FK_Categories_Users FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- =============================================
-- 3. UserAccounts Table
-- =============================================
CREATE TABLE UserAccounts (
    AccountID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    CategoryID INT NULL,
    AccountName NVARCHAR(255) NOT NULL,
    ServiceName NVARCHAR(255) NOT NULL,
    Username NVARCHAR(255) NULL,
    Email NVARCHAR(255) NULL,
    EncryptedPassword NVARCHAR(MAX) NOT NULL, -- Encrypted password
    WebsiteURL NVARCHAR(1000) NULL,
    Notes NVARCHAR(MAX) NULL,
    Tags NVARCHAR(500) NULL, -- Comma-separated tags
    IsFavorite BIT DEFAULT 0,
    PasswordStrength INT NULL, -- 1-5 scale
    LastPasswordChange DATETIME2 DEFAULT GETUTCDATE(),
    PasswordExpiryDate DATETIME2 NULL,
    CreatedAt DATETIME2 DEFAULT GETUTCDATE(),
    UpdatedAt DATETIME2 DEFAULT GETUTCDATE(),
    LastAccessedAt DATETIME2 NULL,
    IsActive BIT DEFAULT 1,
    CONSTRAINT FK_UserAccounts_Users FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE,
    CONSTRAINT FK_UserAccounts_Categories FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID) ON DELETE SET NULL,
    CONSTRAINT CK_UserAccounts_PasswordStrength CHECK (PasswordStrength BETWEEN 1 AND 5)
);

-- =============================================
-- 4. PasswordHistory Table
-- =============================================
CREATE TABLE PasswordHistory (
    HistoryID INT PRIMARY KEY IDENTITY(1,1),
    AccountID INT NOT NULL,
    EncryptedPassword NVARCHAR(MAX) NOT NULL,
    CreatedAt DATETIME2 DEFAULT GETUTCDATE(),
    CONSTRAINT FK_PasswordHistory_UserAccounts FOREIGN KEY (AccountID) REFERENCES UserAccounts(AccountID) ON DELETE CASCADE
);

-- =============================================
-- 5. SharedVaults Table
-- =============================================
CREATE TABLE SharedVaults (
    VaultID INT PRIMARY KEY IDENTITY(1,1),
    VaultName NVARCHAR(255) NOT NULL,
    Description NVARCHAR(500) NULL,
    OwnerUserID INT NOT NULL,
    CreatedAt DATETIME2 DEFAULT GETUTCDATE(),
    UpdatedAt DATETIME2 DEFAULT GETUTCDATE(),
    IsActive BIT DEFAULT 1,
    CONSTRAINT FK_SharedVaults_Users FOREIGN KEY (OwnerUserID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- =============================================
-- 6. VaultMembers Table
-- =============================================
CREATE TABLE VaultMembers (
    VaultMemberID INT PRIMARY KEY IDENTITY(1,1),
    VaultID INT NOT NULL,
    UserID INT NOT NULL,
    PermissionLevel NVARCHAR(20) NOT NULL, -- 'VIEW', 'EDIT', 'ADMIN'
    InvitedBy INT NOT NULL,
    InvitedAt DATETIME2 DEFAULT GETUTCDATE(),
    AcceptedAt DATETIME2 NULL,
    Status NVARCHAR(20) DEFAULT 'PENDING', -- 'PENDING', 'ACCEPTED', 'DECLINED'
    CONSTRAINT FK_VaultMembers_Vaults FOREIGN KEY (VaultID) REFERENCES SharedVaults(VaultID) ON DELETE CASCADE,
    CONSTRAINT FK_VaultMembers_Users FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE,
    CONSTRAINT FK_VaultMembers_InvitedBy FOREIGN KEY (InvitedBy) REFERENCES Users(UserID) ON DELETE NO ACTION,
    CONSTRAINT UQ_VaultMembers_VaultUser UNIQUE(VaultID, UserID),
    CONSTRAINT CK_VaultMembers_PermissionLevel CHECK (PermissionLevel IN ('VIEW', 'EDIT', 'ADMIN')),
    CONSTRAINT CK_VaultMembers_Status CHECK (Status IN ('PENDING', 'ACCEPTED', 'DECLINED'))
);

-- =============================================
-- 7. VaultAccounts Table
-- =============================================
CREATE TABLE VaultAccounts (
    VaultAccountID INT PRIMARY KEY IDENTITY(1,1),
    VaultID INT NOT NULL,
    AccountID INT NOT NULL,
    AddedBy INT NOT NULL,
    AddedAt DATETIME2 DEFAULT GETUTCDATE(),
    CONSTRAINT FK_VaultAccounts_Vaults FOREIGN KEY (VaultID) REFERENCES SharedVaults(VaultID) ON DELETE CASCADE,
    CONSTRAINT FK_VaultAccounts_Accounts FOREIGN KEY (AccountID) REFERENCES UserAccounts(AccountID) ON DELETE CASCADE,
    CONSTRAINT FK_VaultAccounts_AddedBy FOREIGN KEY (AddedBy) REFERENCES Users(UserID) ON DELETE NO ACTION,
    CONSTRAINT UQ_VaultAccounts_VaultAccount UNIQUE(VaultID, AccountID)
);

-- =============================================
-- 8. UserSessions Table
-- =============================================
CREATE TABLE UserSessions (
    SessionID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    SessionToken NVARCHAR(255) UNIQUE NOT NULL,
    IPAddress NVARCHAR(45) NOT NULL,
    UserAgent NVARCHAR(500) NULL,
    DeviceInfo NVARCHAR(500) NULL,
    Location NVARCHAR(255) NULL,
    CreatedAt DATETIME2 DEFAULT GETUTCDATE(),
    LastActivity DATETIME2 DEFAULT GETUTCDATE(),
    ExpiresAt DATETIME2 NOT NULL,
    IsActive BIT DEFAULT 1,
    CONSTRAINT FK_UserSessions_Users FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- =============================================
-- 9. AuditLogs Table
-- =============================================
CREATE TABLE AuditLogs (
    LogID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NULL,
    Action NVARCHAR(100) NOT NULL,
    EntityType NVARCHAR(50) NOT NULL, -- 'User', 'Account', 'Vault', etc.
    EntityID INT NULL,
    Details NVARCHAR(MAX) NULL, -- JSON formatted details
    IPAddress NVARCHAR(45) NULL,
    UserAgent NVARCHAR(500) NULL,
    Timestamp DATETIME2 DEFAULT GETUTCDATE(),
    Severity NVARCHAR(20) DEFAULT 'INFO', -- 'INFO', 'WARNING', 'ERROR', 'CRITICAL'
    CONSTRAINT FK_AuditLogs_Users FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE SET NULL,
    CONSTRAINT CK_AuditLogs_Severity CHECK (Severity IN ('INFO', 'WARNING', 'ERROR', 'CRITICAL'))
);

-- =============================================
-- 10. SecurityAlerts Table
-- =============================================
CREATE TABLE SecurityAlerts (
    AlertID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    AlertType NVARCHAR(50) NOT NULL, -- 'WEAK_PASSWORD', 'BREACH_DETECTED', etc.
    Title NVARCHAR(255) NOT NULL,
    Message NVARCHAR(MAX) NOT NULL,
    Severity NVARCHAR(20) NOT NULL, -- 'LOW', 'MEDIUM', 'HIGH', 'CRITICAL'
    IsRead BIT DEFAULT 0,
    IsResolved BIT DEFAULT 0,
    CreatedAt DATETIME2 DEFAULT GETUTCDATE(),
    ResolvedAt DATETIME2 NULL,
    RelatedEntityType NVARCHAR(50) NULL,
    RelatedEntityID INT NULL,
    CONSTRAINT FK_SecurityAlerts_Users FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE,
    CONSTRAINT CK_SecurityAlerts_Severity CHECK (Severity IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL'))
);

-- =============================================
-- 11. SystemSettings Table
-- =============================================
CREATE TABLE SystemSettings (
    SettingID INT PRIMARY KEY IDENTITY(1,1),
    SettingKey NVARCHAR(100) UNIQUE NOT NULL,
    SettingValue NVARCHAR(MAX) NOT NULL,
    Description NVARCHAR(500) NULL,
    DataType NVARCHAR(20) DEFAULT 'STRING', -- 'STRING', 'INTEGER', 'BOOLEAN', 'JSON'
    IsUserConfigurable BIT DEFAULT 0,
    CreatedAt DATETIME2 DEFAULT GETUTCDATE(),
    UpdatedAt DATETIME2 DEFAULT GETUTCDATE(),
    CONSTRAINT CK_SystemSettings_DataType CHECK (DataType IN ('STRING', 'INTEGER', 'BOOLEAN', 'JSON'))
);

-- =============================================
-- 12. UserPreferences Table
-- =============================================
CREATE TABLE UserPreferences (
    PreferenceID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    PreferenceKey NVARCHAR(100) NOT NULL,
    PreferenceValue NVARCHAR(MAX) NOT NULL,
    CreatedAt DATETIME2 DEFAULT GETUTCDATE(),
    UpdatedAt DATETIME2 DEFAULT GETUTCDATE(),
    CONSTRAINT FK_UserPreferences_Users FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE,
    CONSTRAINT UQ_UserPreferences_UserKey UNIQUE(UserID, PreferenceKey)
);

-- =============================================
-- 13. Families Table
-- =============================================
CREATE TABLE Families (
    FamilyID INT PRIMARY KEY IDENTITY(1,1),
    FamilyName NVARCHAR(255) NOT NULL,
    Description NVARCHAR(500) NULL,
    CreatedBy INT NOT NULL,
    CreatedAt DATETIME2 DEFAULT GETUTCDATE(),
    UpdatedAt DATETIME2 DEFAULT GETUTCDATE(),
    IsActive BIT DEFAULT 1,
    FamilyCode NVARCHAR(20) UNIQUE NOT NULL, -- Unique code for family joining
    MaxMembers INT DEFAULT 10,
    CONSTRAINT FK_Families_CreatedBy FOREIGN KEY (CreatedBy) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- =============================================
-- 14. FamilyMembers Table
-- =============================================
CREATE TABLE FamilyMembers (
    FamilyMemberID INT PRIMARY KEY IDENTITY(1,1),
    FamilyID INT NOT NULL,
    UserID INT NOT NULL,
    Role NVARCHAR(20) NOT NULL, -- 'ADMIN', 'PARENT', 'CHILD', 'MEMBER'
    InvitedBy INT NOT NULL,
    InvitedAt DATETIME2 DEFAULT GETUTCDATE(),
    JoinedAt DATETIME2 NULL,
    Status NVARCHAR(20) DEFAULT 'PENDING', -- 'PENDING', 'ACTIVE', 'SUSPENDED', 'LEFT'
    CanShareAccounts BIT DEFAULT 1,
    CanViewSharedAccounts BIT DEFAULT 1,
    CanInviteMembers BIT DEFAULT 0,
    CONSTRAINT FK_FamilyMembers_Family FOREIGN KEY (FamilyID) REFERENCES Families(FamilyID) ON DELETE CASCADE,
    CONSTRAINT FK_FamilyMembers_User FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE,
    CONSTRAINT FK_FamilyMembers_InvitedBy FOREIGN KEY (InvitedBy) REFERENCES Users(UserID) ON DELETE NO ACTION,
    CONSTRAINT UQ_FamilyMembers_FamilyUser UNIQUE(FamilyID, UserID),
    CONSTRAINT CK_FamilyMembers_Role CHECK (Role IN ('ADMIN', 'PARENT', 'CHILD', 'MEMBER')),
    CONSTRAINT CK_FamilyMembers_Status CHECK (Status IN ('PENDING', 'ACTIVE', 'SUSPENDED', 'LEFT'))
);

-- =============================================
-- 15. FamilySharedAccounts Table
-- =============================================
CREATE TABLE FamilySharedAccounts (
    FamilyShareID INT PRIMARY KEY IDENTITY(1,1),
    FamilyID INT NOT NULL,
    AccountID INT NOT NULL,
    SharedBy INT NOT NULL,
    SharedAt DATETIME2 DEFAULT GETUTCDATE(),
    ShareType NVARCHAR(20) DEFAULT 'VIEW', -- 'VIEW', 'USE', 'EDIT'
    ExpiresAt DATETIME2 NULL,
    IsActive BIT DEFAULT 1,
    Notes NVARCHAR(500) NULL,
    CONSTRAINT FK_FamilySharedAccounts_Family FOREIGN KEY (FamilyID) REFERENCES Families(FamilyID) ON DELETE CASCADE,
    CONSTRAINT FK_FamilySharedAccounts_Account FOREIGN KEY (AccountID) REFERENCES UserAccounts(AccountID) ON DELETE CASCADE,
    CONSTRAINT FK_FamilySharedAccounts_SharedBy FOREIGN KEY (SharedBy) REFERENCES Users(UserID) ON DELETE NO ACTION,
    CONSTRAINT UQ_FamilySharedAccounts_FamilyAccount UNIQUE(FamilyID, AccountID),
    CONSTRAINT CK_FamilySharedAccounts_ShareType CHECK (ShareType IN ('VIEW', 'USE', 'EDIT'))
);

-- =============================================
-- 16. FamilyInvitations Table
-- =============================================
CREATE TABLE FamilyInvitations (
    InvitationID INT PRIMARY KEY IDENTITY(1,1),
    FamilyID INT NOT NULL,
    InviterUserID INT NOT NULL,
    InviteeEmail NVARCHAR(255) NOT NULL,
    InviteeUserID INT NULL, -- Set when user registers/exists
    InvitationCode NVARCHAR(50) UNIQUE NOT NULL,
    ProposedRole NVARCHAR(20) NOT NULL,
    Message NVARCHAR(500) NULL,
    CreatedAt DATETIME2 DEFAULT GETUTCDATE(),
    ExpiresAt DATETIME2 DEFAULT DATEADD(DAY, 7, GETUTCDATE()),
    AcceptedAt DATETIME2 NULL,
    RejectedAt DATETIME2 NULL,
    Status NVARCHAR(20) DEFAULT 'PENDING', -- 'PENDING', 'ACCEPTED', 'REJECTED', 'EXPIRED'
    CONSTRAINT FK_FamilyInvitations_Family FOREIGN KEY (FamilyID) REFERENCES Families(FamilyID) ON DELETE CASCADE,
    CONSTRAINT FK_FamilyInvitations_Inviter FOREIGN KEY (InviterUserID) REFERENCES Users(UserID) ON DELETE CASCADE,
    CONSTRAINT FK_FamilyInvitations_Invitee FOREIGN KEY (InviteeUserID) REFERENCES Users(UserID) ON DELETE CASCADE,
    CONSTRAINT CK_FamilyInvitations_ProposedRole CHECK (ProposedRole IN ('ADMIN', 'PARENT', 'CHILD', 'MEMBER')),
    CONSTRAINT CK_FamilyInvitations_Status CHECK (Status IN ('PENDING', 'ACCEPTED', 'REJECTED', 'EXPIRED'))
);

-- =============================================
-- INDEXES FOR PERFORMANCE
-- =============================================

-- Users table indexes
CREATE INDEX IX_Users_Email ON Users(Email);
CREATE INDEX IX_Users_LastLoginAt ON Users(LastLoginAt);
CREATE INDEX IX_Users_IsActive ON Users(IsActive);

-- UserAccounts table indexes
CREATE INDEX IX_UserAccounts_UserID ON UserAccounts(UserID);
CREATE INDEX IX_UserAccounts_CategoryID ON UserAccounts(CategoryID);
CREATE INDEX IX_UserAccounts_ServiceName ON UserAccounts(ServiceName);
CREATE INDEX IX_UserAccounts_LastAccessedAt ON UserAccounts(LastAccessedAt);
CREATE INDEX IX_UserAccounts_IsActive ON UserAccounts(IsActive);
CREATE INDEX IX_UserAccounts_IsFavorite ON UserAccounts(IsFavorite);

-- Categories table indexes
CREATE INDEX IX_Categories_UserID ON Categories(UserID);
CREATE INDEX IX_Categories_SortOrder ON Categories(SortOrder);

-- PasswordHistory table indexes
CREATE INDEX IX_PasswordHistory_AccountID ON PasswordHistory(AccountID);
CREATE INDEX IX_PasswordHistory_CreatedAt ON PasswordHistory(CreatedAt);

-- SharedVaults table indexes
CREATE INDEX IX_SharedVaults_OwnerUserID ON SharedVaults(OwnerUserID);
CREATE INDEX IX_SharedVaults_IsActive ON SharedVaults(IsActive);

-- VaultMembers table indexes
CREATE INDEX IX_VaultMembers_VaultID ON VaultMembers(VaultID);
CREATE INDEX IX_VaultMembers_UserID ON VaultMembers(UserID);
CREATE INDEX IX_VaultMembers_Status ON VaultMembers(Status);

-- VaultAccounts table indexes
CREATE INDEX IX_VaultAccounts_VaultID ON VaultAccounts(VaultID);
CREATE INDEX IX_VaultAccounts_AccountID ON VaultAccounts(AccountID);

-- AuditLogs table indexes
CREATE INDEX IX_AuditLogs_UserID ON AuditLogs(UserID);
CREATE INDEX IX_AuditLogs_Timestamp ON AuditLogs(Timestamp);
CREATE INDEX IX_AuditLogs_Action ON AuditLogs(Action);
CREATE INDEX IX_AuditLogs_EntityType ON AuditLogs(EntityType);
CREATE INDEX IX_AuditLogs_Severity ON AuditLogs(Severity);

-- UserSessions table indexes
CREATE INDEX IX_UserSessions_UserID ON UserSessions(UserID);
CREATE INDEX IX_UserSessions_SessionToken ON UserSessions(SessionToken);
CREATE INDEX IX_UserSessions_IsActive ON UserSessions(IsActive);
CREATE INDEX IX_UserSessions_ExpiresAt ON UserSessions(ExpiresAt);

-- SecurityAlerts table indexes
CREATE INDEX IX_SecurityAlerts_UserID ON SecurityAlerts(UserID);
CREATE INDEX IX_SecurityAlerts_IsRead ON SecurityAlerts(IsRead);
CREATE INDEX IX_SecurityAlerts_Severity ON SecurityAlerts(Severity);
CREATE INDEX IX_SecurityAlerts_CreatedAt ON SecurityAlerts(CreatedAt);

-- SystemSettings table indexes
CREATE INDEX IX_SystemSettings_SettingKey ON SystemSettings(SettingKey);

-- UserPreferences table indexes
CREATE INDEX IX_UserPreferences_UserID ON UserPreferences(UserID);

-- Families table indexes
CREATE INDEX IX_Families_CreatedBy ON Families(CreatedBy);
CREATE INDEX IX_Families_FamilyCode ON Families(FamilyCode);
CREATE INDEX IX_Families_IsActive ON Families(IsActive);

-- FamilyMembers table indexes
CREATE INDEX IX_FamilyMembers_FamilyID ON FamilyMembers(FamilyID);
CREATE INDEX IX_FamilyMembers_UserID ON FamilyMembers(UserID);
CREATE INDEX IX_FamilyMembers_Status ON FamilyMembers(Status);
CREATE INDEX IX_FamilyMembers_Role ON FamilyMembers(Role);

-- FamilySharedAccounts table indexes
CREATE INDEX IX_FamilySharedAccounts_FamilyID ON FamilySharedAccounts(FamilyID);
CREATE INDEX IX_FamilySharedAccounts_AccountID ON FamilySharedAccounts(AccountID);
CREATE INDEX IX_FamilySharedAccounts_SharedBy ON FamilySharedAccounts(SharedBy);
CREATE INDEX IX_FamilySharedAccounts_IsActive ON FamilySharedAccounts(IsActive);

-- FamilyInvitations table indexes
CREATE INDEX IX_FamilyInvitations_FamilyID ON FamilyInvitations(FamilyID);
CREATE INDEX IX_FamilyInvitations_InviteeEmail ON FamilyInvitations(InviteeEmail);
CREATE INDEX IX_FamilyInvitations_InvitationCode ON FamilyInvitations(InvitationCode);
CREATE INDEX IX_FamilyInvitations_Status ON FamilyInvitations(Status);
CREATE INDEX IX_FamilyInvitations_ExpiresAt ON FamilyInvitations(ExpiresAt);

-- =============================================
-- TRIGGERS FOR AUDIT TRAIL
-- =============================================

-- Trigger for Users table updates
CREATE TRIGGER TR_Users_UpdatedAt
ON Users
AFTER UPDATE
AS
BEGIN
    UPDATE Users 
    SET UpdatedAt = GETUTCDATE()
    FROM Users u
    INNER JOIN inserted i ON u.UserID = i.UserID;
END;
GO

-- Trigger for UserAccounts table updates
CREATE TRIGGER TR_UserAccounts_UpdatedAt
ON UserAccounts
AFTER UPDATE
AS
BEGIN
    UPDATE UserAccounts 
    SET UpdatedAt = GETUTCDATE()
    FROM UserAccounts ua
    INNER JOIN inserted i ON ua.AccountID = i.AccountID;
END;
GO

-- Trigger for Categories table updates
CREATE TRIGGER TR_Categories_UpdatedAt
ON Categories
AFTER UPDATE
AS
BEGIN
    UPDATE Categories 
    SET UpdatedAt = GETUTCDATE()
    FROM Categories c
    INNER JOIN inserted i ON c.CategoryID = i.CategoryID;
END;
GO

-- Trigger for SharedVaults table updates
CREATE TRIGGER TR_SharedVaults_UpdatedAt
ON SharedVaults
AFTER UPDATE
AS
BEGIN
    UPDATE SharedVaults 
    SET UpdatedAt = GETUTCDATE()
    FROM SharedVaults sv
    INNER JOIN inserted i ON sv.VaultID = i.VaultID;
END;
GO

-- Trigger for SystemSettings table updates
CREATE TRIGGER TR_SystemSettings_UpdatedAt
ON SystemSettings
AFTER UPDATE
AS
BEGIN
    UPDATE SystemSettings 
    SET UpdatedAt = GETUTCDATE()
    FROM SystemSettings ss
    INNER JOIN inserted i ON ss.SettingID = i.SettingID;
END;
GO

-- Trigger for UserPreferences table updates
CREATE TRIGGER TR_UserPreferences_UpdatedAt
ON UserPreferences
AFTER UPDATE
AS
BEGIN
    UPDATE UserPreferences 
    SET UpdatedAt = GETUTCDATE()
    FROM UserPreferences up
    INNER JOIN inserted i ON up.PreferenceID = i.PreferenceID;
END;
GO

-- Trigger for Families table updates
CREATE TRIGGER TR_Families_UpdatedAt
ON Families
AFTER UPDATE
AS
BEGIN
    UPDATE Families 
    SET UpdatedAt = GETUTCDATE()
    FROM Families f
    INNER JOIN inserted i ON f.FamilyID = i.FamilyID;
END;
GO

-- =============================================
-- STORED PROCEDURES FOR COMMON OPERATIONS
-- =============================================

-- Procedure to create a new user account
CREATE PROCEDURE sp_CreateUser
    @Email NVARCHAR(255),
    @FirstName NVARCHAR(100),
    @LastName NVARCHAR(100),
    @PasswordHash NVARCHAR(255),
    @Salt NVARCHAR(255)
AS
BEGIN
    SET NOCOUNT ON;
    
    INSERT INTO Users (Email, FirstName, LastName, PasswordHash, Salt)
    VALUES (@Email, @FirstName, @LastName, @PasswordHash, @Salt);
    
    SELECT SCOPE_IDENTITY() AS UserID;
END;
GO

-- Procedure to authenticate user
CREATE PROCEDURE sp_AuthenticateUser
    @Email NVARCHAR(255),
    @PasswordHash NVARCHAR(255)
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT UserID, FirstName, LastName, Email, IsActive, EmailVerified, TwoFactorEnabled
    FROM Users
    WHERE Email = @Email 
      AND PasswordHash = @PasswordHash 
      AND IsActive = 1
      AND (AccountLockedUntil IS NULL OR AccountLockedUntil < GETUTCDATE());
      
    -- Update last login time
    UPDATE Users 
    SET LastLoginAt = GETUTCDATE(), 
        FailedLoginAttempts = 0
    WHERE Email = @Email 
      AND PasswordHash = @PasswordHash 
      AND IsActive = 1;
END;
GO

-- Procedure to add a new account
CREATE PROCEDURE sp_AddAccount
    @UserID INT,
    @CategoryID INT = NULL,
    @AccountName NVARCHAR(255),
    @ServiceName NVARCHAR(255),
    @Username NVARCHAR(255) = NULL,
    @Email NVARCHAR(255) = NULL,
    @EncryptedPassword NVARCHAR(MAX),
    @WebsiteURL NVARCHAR(1000) = NULL,
    @Notes NVARCHAR(MAX) = NULL,
    @Tags NVARCHAR(500) = NULL,
    @PasswordStrength INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    INSERT INTO UserAccounts (
        UserID, CategoryID, AccountName, ServiceName, Username, Email,
        EncryptedPassword, WebsiteURL, Notes, Tags, PasswordStrength
    )
    VALUES (
        @UserID, @CategoryID, @AccountName, @ServiceName, @Username, @Email,
        @EncryptedPassword, @WebsiteURL, @Notes, @Tags, @PasswordStrength
    );
    
    SELECT SCOPE_IDENTITY() AS AccountID;
END;
GO

-- Procedure to create a new family
CREATE PROCEDURE sp_CreateFamily
    @FamilyName NVARCHAR(255),
    @Description NVARCHAR(500) = NULL,
    @CreatedBy INT,
    @MaxMembers INT = 10
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @FamilyCode NVARCHAR(20);
    DECLARE @FamilyID INT;
    
    -- Generate unique family code
    SET @FamilyCode = 'FAM' + RIGHT('000000' + CAST(ABS(CHECKSUM(NEWID())) % 1000000 AS VARCHAR(6)), 6);
    
    -- Ensure family code is unique
    WHILE EXISTS (SELECT 1 FROM Families WHERE FamilyCode = @FamilyCode)
    BEGIN
        SET @FamilyCode = 'FAM' + RIGHT('000000' + CAST(ABS(CHECKSUM(NEWID())) % 1000000 AS VARCHAR(6)), 6);
    END
    
    INSERT INTO Families (FamilyName, Description, CreatedBy, FamilyCode, MaxMembers)
    VALUES (@FamilyName, @Description, @CreatedBy, @FamilyCode, @MaxMembers);
    
    SET @FamilyID = SCOPE_IDENTITY();
    
    -- Add creator as family admin
    INSERT INTO FamilyMembers (FamilyID, UserID, Role, InvitedBy, JoinedAt, Status, CanInviteMembers)
    VALUES (@FamilyID, @CreatedBy, 'ADMIN', @CreatedBy, GETUTCDATE(), 'ACTIVE', 1);
    
    SELECT @FamilyID AS FamilyID, @FamilyCode AS FamilyCode;
END;
GO

-- Procedure to invite family member
CREATE PROCEDURE sp_InviteFamilyMember
    @FamilyID INT,
    @InviterUserID INT,
    @InviteeEmail NVARCHAR(255),
    @ProposedRole NVARCHAR(20),
    @Message NVARCHAR(500) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @InvitationCode NVARCHAR(50);
    DECLARE @InviteeUserID INT = NULL;
    
    -- Check if inviter has permission
    IF NOT EXISTS (
        SELECT 1 FROM FamilyMembers 
        WHERE FamilyID = @FamilyID 
          AND UserID = @InviterUserID 
          AND Status = 'ACTIVE'
          AND (Role IN ('ADMIN', 'PARENT') OR CanInviteMembers = 1)
    )
    BEGIN
        RAISERROR('User does not have permission to invite family members', 16, 1);
        RETURN;
    END
    
    -- Check if family has space
    DECLARE @CurrentMembers INT, @MaxMembers INT;
    SELECT @CurrentMembers = COUNT(*), @MaxMembers = MAX(f.MaxMembers)
    FROM FamilyMembers fm
    INNER JOIN Families f ON fm.FamilyID = f.FamilyID
    WHERE fm.FamilyID = @FamilyID AND fm.Status = 'ACTIVE';
    
    IF @CurrentMembers >= @MaxMembers
    BEGIN
        RAISERROR('Family has reached maximum member limit', 16, 1);
        RETURN;
    END
    
    -- Check if user exists
    SELECT @InviteeUserID = UserID FROM Users WHERE Email = @InviteeEmail AND IsActive = 1;
    
    -- Check if already a member
    IF @InviteeUserID IS NOT NULL AND EXISTS (
        SELECT 1 FROM FamilyMembers 
        WHERE FamilyID = @FamilyID AND UserID = @InviteeUserID AND Status IN ('ACTIVE', 'PENDING')
    )
    BEGIN
        RAISERROR('User is already a member or has pending invitation', 16, 1);
        RETURN;
    END
    
    -- Generate unique invitation code
    SET @InvitationCode = 'INV' + RIGHT('000000000' + CAST(ABS(CHECKSUM(NEWID())) % 1000000000 AS VARCHAR(9)), 9);
    
    WHILE EXISTS (SELECT 1 FROM FamilyInvitations WHERE InvitationCode = @InvitationCode)
    BEGIN
        SET @InvitationCode = 'INV' + RIGHT('000000000' + CAST(ABS(CHECKSUM(NEWID())) % 1000000000 AS VARCHAR(9)), 9);
    END
    
    INSERT INTO FamilyInvitations (
        FamilyID, InviterUserID, InviteeEmail, InviteeUserID, 
        InvitationCode, ProposedRole, Message
    )
    VALUES (
        @FamilyID, @InviterUserID, @InviteeEmail, @InviteeUserID,
        @InvitationCode, @ProposedRole, @Message
    );
    
    SELECT SCOPE_IDENTITY() AS InvitationID, @InvitationCode AS InvitationCode;
END;
GO

-- Procedure to share account with family
CREATE PROCEDURE sp_ShareAccountWithFamily
    @AccountID INT,
    @FamilyID INT,
    @SharedBy INT,
    @ShareType NVARCHAR(20) = 'VIEW',
    @ExpiresAt DATETIME2 = NULL,
    @Notes NVARCHAR(500) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    -- Verify user owns the account
    IF NOT EXISTS (
        SELECT 1 FROM UserAccounts 
        WHERE AccountID = @AccountID AND UserID = @SharedBy AND IsActive = 1
    )
    BEGIN
        RAISERROR('Account not found or user does not own this account', 16, 1);
        RETURN;
    END
    
    -- Verify user is family member with sharing permissions
    IF NOT EXISTS (
        SELECT 1 FROM FamilyMembers 
        WHERE FamilyID = @FamilyID 
          AND UserID = @SharedBy 
          AND Status = 'ACTIVE'
          AND CanShareAccounts = 1
    )
    BEGIN
        RAISERROR('User is not authorized to share accounts in this family', 16, 1);
        RETURN;
    END
    
    -- Check if already shared
    IF EXISTS (
        SELECT 1 FROM FamilySharedAccounts 
        WHERE FamilyID = @FamilyID AND AccountID = @AccountID AND IsActive = 1
    )
    BEGIN
        RAISERROR('Account is already shared with this family', 16, 1);
        RETURN;
    END
    
    INSERT INTO FamilySharedAccounts (
        FamilyID, AccountID, SharedBy, ShareType, ExpiresAt, Notes
    )
    VALUES (
        @FamilyID, @AccountID, @SharedBy, @ShareType, @ExpiresAt, @Notes
    );
    
    SELECT SCOPE_IDENTITY() AS FamilyShareID;
END;
GO

-- =============================================
-- INSERT DEFAULT SYSTEM SETTINGS
-- =============================================
INSERT INTO SystemSettings (SettingKey, SettingValue, Description, DataType, IsUserConfigurable)
VALUES 
    ('PASSWORD_MIN_LENGTH', '8', 'Minimum password length requirement', 'INTEGER', 1),
    ('PASSWORD_REQUIRE_UPPERCASE', 'true', 'Require uppercase letters in passwords', 'BOOLEAN', 1),
    ('PASSWORD_REQUIRE_LOWERCASE', 'true', 'Require lowercase letters in passwords', 'BOOLEAN', 1),
    ('PASSWORD_REQUIRE_NUMBERS', 'true', 'Require numbers in passwords', 'BOOLEAN', 1),
    ('PASSWORD_REQUIRE_SYMBOLS', 'true', 'Require special characters in passwords', 'BOOLEAN', 1),
    ('SESSION_TIMEOUT_MINUTES', '30', 'Session timeout in minutes', 'INTEGER', 1),
    ('MAX_LOGIN_ATTEMPTS', '5', 'Maximum failed login attempts before lockout', 'INTEGER', 0),
    ('ACCOUNT_LOCKOUT_MINUTES', '15', 'Account lockout duration in minutes', 'INTEGER', 0),
    ('ENABLE_TWO_FACTOR', 'true', 'Enable two-factor authentication', 'BOOLEAN', 0),
    ('PASSWORD_HISTORY_COUNT', '5', 'Number of previous passwords to remember', 'INTEGER', 1);

PRINT 'Account Management Database created successfully!';
PRINT 'Database includes:';
PRINT '- 12 Tables with proper relationships';
PRINT '- Performance indexes';
PRINT '- Data integrity constraints';
PRINT '- Audit triggers';
PRINT '- Common stored procedures';
PRINT '- Default system settings';
GO