# Account Management Database Schema Design

## Overview
This document outlines the database schema for the Account Management Application. The design focuses on security, scalability, and efficient data organization.

## Database Design Principles
- **Normalization**: Tables are normalized to 3NF to reduce redundancy
- **Security**: Sensitive data is encrypted and access is controlled
- **Performance**: Proper indexing for frequently queried columns
- **Audit Trail**: Comprehensive logging of all data changes
- **Scalability**: Designed to handle large volumes of data and users

## Entity Relationship Overview

### Core Entities
1. **Users** - System users and their profiles
2. **UserAccounts** - Individual account credentials stored by users
3. **Categories** - Organizational categories for accounts
4. **SharedVaults** - Shared collections of accounts
5. **Families** - Family groups for account sharing
6. **FamilyMembers** - Family membership and roles
7. **FamilySharedAccounts** - Accounts shared within families
8. **AuditLogs** - Security and activity tracking
9. **UserSessions** - Active user sessions
10. **PasswordHistory** - Historical password tracking

## Table Definitions

### 1. Users Table
Stores user profile information and authentication details.

```sql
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
```

### 2. Categories Table
Defines categories for organizing user accounts.

```sql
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
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);
```

### 3. UserAccounts Table
Stores encrypted account credentials and metadata.

```sql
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
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID) ON DELETE SET NULL
);
```

### 4. PasswordHistory Table
Tracks password changes for security and compliance.

```sql
CREATE TABLE PasswordHistory (
    HistoryID INT PRIMARY KEY IDENTITY(1,1),
    AccountID INT NOT NULL,
    EncryptedPassword NVARCHAR(MAX) NOT NULL,
    CreatedAt DATETIME2 DEFAULT GETUTCDATE(),
    FOREIGN KEY (AccountID) REFERENCES UserAccounts(AccountID) ON DELETE CASCADE
);
```

### 5. SharedVaults Table
Manages shared collections of accounts for collaboration.

```sql
CREATE TABLE SharedVaults (
    VaultID INT PRIMARY KEY IDENTITY(1,1),
    VaultName NVARCHAR(255) NOT NULL,
    Description NVARCHAR(500) NULL,
    OwnerUserID INT NOT NULL,
    CreatedAt DATETIME2 DEFAULT GETUTCDATE(),
    UpdatedAt DATETIME2 DEFAULT GETUTCDATE(),
    IsActive BIT DEFAULT 1,
    FOREIGN KEY (OwnerUserID) REFERENCES Users(UserID) ON DELETE CASCADE
);
```

### 6. VaultMembers Table
Manages access permissions for shared vaults.

```sql
CREATE TABLE VaultMembers (
    VaultMemberID INT PRIMARY KEY IDENTITY(1,1),
    VaultID INT NOT NULL,
    UserID INT NOT NULL,
    PermissionLevel NVARCHAR(20) NOT NULL, -- 'VIEW', 'EDIT', 'ADMIN'
    InvitedBy INT NOT NULL,
    InvitedAt DATETIME2 DEFAULT GETUTCDATE(),
    AcceptedAt DATETIME2 NULL,
    Status NVARCHAR(20) DEFAULT 'PENDING', -- 'PENDING', 'ACCEPTED', 'DECLINED'
    FOREIGN KEY (VaultID) REFERENCES SharedVaults(VaultID) ON DELETE CASCADE,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE,
    FOREIGN KEY (InvitedBy) REFERENCES Users(UserID) ON DELETE NO ACTION,
    UNIQUE(VaultID, UserID)
);
```

### 7. VaultAccounts Table
Links accounts to shared vaults.

```sql
CREATE TABLE VaultAccounts (
    VaultAccountID INT PRIMARY KEY IDENTITY(1,1),
    VaultID INT NOT NULL,
    AccountID INT NOT NULL,
    AddedBy INT NOT NULL,
    AddedAt DATETIME2 DEFAULT GETUTCDATE(),
    FOREIGN KEY (VaultID) REFERENCES SharedVaults(VaultID) ON DELETE CASCADE,
    FOREIGN KEY (AccountID) REFERENCES UserAccounts(AccountID) ON DELETE CASCADE,
    FOREIGN KEY (AddedBy) REFERENCES Users(UserID) ON DELETE NO ACTION,
    UNIQUE(VaultID, AccountID)
);
```

### 8. UserSessions Table
Manages active user sessions for security tracking.

```sql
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
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);
```

### 9. AuditLogs Table
Comprehensive audit trail for security and compliance.

```sql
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
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE SET NULL
);
```

### 10. SecurityAlerts Table
Tracks security events and alerts.

```sql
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
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);
```

### 11. SystemSettings Table
Stores application-wide configuration settings.

```sql
CREATE TABLE SystemSettings (
    SettingID INT PRIMARY KEY IDENTITY(1,1),
    SettingKey NVARCHAR(100) UNIQUE NOT NULL,
    SettingValue NVARCHAR(MAX) NOT NULL,
    Description NVARCHAR(500) NULL,
    DataType NVARCHAR(20) DEFAULT 'STRING', -- 'STRING', 'INTEGER', 'BOOLEAN', 'JSON'
    IsUserConfigurable BIT DEFAULT 0,
    CreatedAt DATETIME2 DEFAULT GETUTCDATE(),
    UpdatedAt DATETIME2 DEFAULT GETUTCDATE()
);
```

### 12. UserPreferences Table
Stores individual user preferences and settings.

```sql
CREATE TABLE UserPreferences (
    PreferenceID INT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    PreferenceKey NVARCHAR(100) NOT NULL,
    PreferenceValue NVARCHAR(MAX) NOT NULL,
    CreatedAt DATETIME2 DEFAULT GETUTCDATE(),
    UpdatedAt DATETIME2 DEFAULT GETUTCDATE(),
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE,
    UNIQUE(UserID, PreferenceKey)
);
```

### 13. Families Table
Manages family groups for account sharing and collaboration.

```sql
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
    FOREIGN KEY (CreatedBy) REFERENCES Users(UserID) ON DELETE CASCADE
);
```

### 14. FamilyMembers Table
Manages family membership, roles, and permissions.

```sql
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
    FOREIGN KEY (FamilyID) REFERENCES Families(FamilyID) ON DELETE CASCADE,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE,
    FOREIGN KEY (InvitedBy) REFERENCES Users(UserID) ON DELETE NO ACTION,
    UNIQUE(FamilyID, UserID)
);
```

### 15. FamilySharedAccounts Table
Tracks accounts shared within family groups with specific permissions.

```sql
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
    FOREIGN KEY (FamilyID) REFERENCES Families(FamilyID) ON DELETE CASCADE,
    FOREIGN KEY (AccountID) REFERENCES UserAccounts(AccountID) ON DELETE CASCADE,
    FOREIGN KEY (SharedBy) REFERENCES Users(UserID) ON DELETE NO ACTION,
    UNIQUE(FamilyID, AccountID)
);
```

### 16. FamilyInvitations Table
Manages family invitations and tracks invitation status.

```sql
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
    FOREIGN KEY (FamilyID) REFERENCES Families(FamilyID) ON DELETE CASCADE,
    FOREIGN KEY (InviterUserID) REFERENCES Users(UserID) ON DELETE CASCADE,
    FOREIGN KEY (InviteeUserID) REFERENCES Users(UserID) ON DELETE CASCADE
);
```

## Indexes for Performance

```sql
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

-- Categories table indexes
CREATE INDEX IX_Categories_UserID ON Categories(UserID);
CREATE INDEX IX_Categories_SortOrder ON Categories(SortOrder);

-- AuditLogs table indexes
CREATE INDEX IX_AuditLogs_UserID ON AuditLogs(UserID);
CREATE INDEX IX_AuditLogs_Timestamp ON AuditLogs(Timestamp);
CREATE INDEX IX_AuditLogs_Action ON AuditLogs(Action);
CREATE INDEX IX_AuditLogs_EntityType ON AuditLogs(EntityType);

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
```

## Security Considerations

### 1. Encryption
- All passwords are encrypted using AES-256 encryption
- Encryption keys are stored separately from the database
- User password hashes use bcrypt with high cost factor
- Family invitation codes are cryptographically secure

### 2. Access Control
- Row-level security to ensure users can only access their own data
- Family-based access control with role-based permissions
- Hierarchical family roles (ADMIN > PARENT > MEMBER > CHILD)
- Granular sharing permissions for family accounts
- Stored procedures for all data access operations
- Parameterized queries to prevent SQL injection

### 3. Audit Trail
- All data modifications are logged in AuditLogs table
- Family activities tracked with detailed audit logs
- Sensitive operations trigger security alerts
- Failed login attempts are tracked and rate-limited
- Family account sharing activities monitored

### 4. Family Security Features
- Family codes expire and can be regenerated
- Invitation links have expiration dates
- Role-based permissions prevent unauthorized access
- Child protection features with restricted sharing
- Family administrators can suspend member access

## Data Retention Policy

### Active Data
- User accounts and data retained while account is active
- Session data purged after expiration
- Audit logs retained for 7 years

### Deleted Data
- Soft delete for user accounts (IsActive = 0)
- Hard delete after 30 days with user confirmation
- Secure deletion of all related encrypted data

## Backup and Recovery

### Regular Backups
- Daily full database backups
- Transaction log backups every 15 minutes
- Encrypted backup files stored in secure locations

### Recovery Procedures
- Point-in-time recovery capability
- Automated failover for high availability
- Disaster recovery site with data replication

---

This schema provides a robust foundation for the Account Management application with proper security, performance, and scalability considerations.