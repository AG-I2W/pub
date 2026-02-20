# Account Management Database Diagram

## Entity Relationship Diagram (ERD)

This document provides a visual representation of the Account Management database schema with all table relationships and key constraints.

## Database Diagram (Mermaid Format)

```mermaid
erDiagram
    Users ||--o{ UserAccounts : "owns"
    Users ||--o{ Categories : "creates"
    Users ||--o{ SharedVaults : "owns"
    Users ||--o{ VaultMembers : "member_of"
    Users ||--o{ UserSessions : "has"
    Users ||--o{ AuditLogs : "performs"
    Users ||--o{ SecurityAlerts : "receives"
    Users ||--o{ UserPreferences : "configures"
    Users ||--o{ Families : "creates"
    Users ||--o{ FamilyMembers : "member_of"
    Users ||--o{ FamilyInvitations : "invites"
    
    Categories ||--o{ UserAccounts : "categorizes"
    
    UserAccounts ||--o{ PasswordHistory : "tracks"
    UserAccounts ||--o{ VaultAccounts : "shared_in"
    UserAccounts ||--o{ FamilySharedAccounts : "shared_in_family"
    
    SharedVaults ||--o{ VaultMembers : "has_members"
    SharedVaults ||--o{ VaultAccounts : "contains"
    
    Families ||--o{ FamilyMembers : "has_members"
    Families ||--o{ FamilySharedAccounts : "contains"
    Families ||--o{ FamilyInvitations : "has_invitations"
    
    Users {
        int UserID PK
        nvarchar Email UK
        nvarchar FirstName
        nvarchar LastName
        nvarchar PasswordHash
        nvarchar Salt
        bit IsActive
        bit EmailVerified
        bit TwoFactorEnabled
        nvarchar TwoFactorSecret
        datetime2 CreatedAt
        datetime2 UpdatedAt
        datetime2 LastLoginAt
        int FailedLoginAttempts
        datetime2 AccountLockedUntil
        nvarchar PreferredLanguage
        nvarchar TimeZone
    }
    
    Categories {
        int CategoryID PK
        int UserID FK
        nvarchar CategoryName
        nvarchar Description
        nvarchar Color
        nvarchar IconName
        int SortOrder
        datetime2 CreatedAt
        datetime2 UpdatedAt
    }
    
    UserAccounts {
        int AccountID PK
        int UserID FK
        int CategoryID FK
        nvarchar AccountName
        nvarchar ServiceName
        nvarchar Username
        nvarchar Email
        nvarchar EncryptedPassword
        nvarchar WebsiteURL
        nvarchar Notes
        nvarchar Tags
        bit IsFavorite
        int PasswordStrength
        datetime2 LastPasswordChange
        datetime2 PasswordExpiryDate
        datetime2 CreatedAt
        datetime2 UpdatedAt
        datetime2 LastAccessedAt
        bit IsActive
    }
    
    PasswordHistory {
        int HistoryID PK
        int AccountID FK
        nvarchar EncryptedPassword
        datetime2 CreatedAt
    }
    
    SharedVaults {
        int VaultID PK
        nvarchar VaultName
        nvarchar Description
        int OwnerUserID FK
        datetime2 CreatedAt
        datetime2 UpdatedAt
        bit IsActive
    }
    
    VaultMembers {
        int VaultMemberID PK
        int VaultID FK
        int UserID FK
        nvarchar PermissionLevel
        int InvitedBy FK
        datetime2 InvitedAt
        datetime2 AcceptedAt
        nvarchar Status
    }
    
    VaultAccounts {
        int VaultAccountID PK
        int VaultID FK
        int AccountID FK
        int AddedBy FK
        datetime2 AddedAt
    }
    
    UserSessions {
        int SessionID PK
        int UserID FK
        nvarchar SessionToken UK
        nvarchar IPAddress
        nvarchar UserAgent
        nvarchar DeviceInfo
        nvarchar Location
        datetime2 CreatedAt
        datetime2 LastActivity
        datetime2 ExpiresAt
        bit IsActive
    }
    
    AuditLogs {
        int LogID PK
        int UserID FK
        nvarchar Action
        nvarchar EntityType
        int EntityID
        nvarchar Details
        nvarchar IPAddress
        nvarchar UserAgent
        datetime2 Timestamp
        nvarchar Severity
    }
    
    SecurityAlerts {
        int AlertID PK
        int UserID FK
        nvarchar AlertType
        nvarchar Title
        nvarchar Message
        nvarchar Severity
        bit IsRead
        bit IsResolved
        datetime2 CreatedAt
        datetime2 ResolvedAt
        nvarchar RelatedEntityType
        int RelatedEntityID
    }
    
    SystemSettings {
        int SettingID PK
        nvarchar SettingKey UK
        nvarchar SettingValue
        nvarchar Description
        nvarchar DataType
        bit IsUserConfigurable
        datetime2 CreatedAt
        datetime2 UpdatedAt
    }
    
    UserPreferences {
        int PreferenceID PK
        int UserID FK
        nvarchar PreferenceKey
        nvarchar PreferenceValue
        datetime2 CreatedAt
        datetime2 UpdatedAt
    }
    
    Families {
        int FamilyID PK
        nvarchar FamilyName
        nvarchar Description
        int CreatedBy FK
        datetime2 CreatedAt
        datetime2 UpdatedAt
        bit IsActive
        nvarchar FamilyCode UK
        int MaxMembers
    }
    
    FamilyMembers {
        int FamilyMemberID PK
        int FamilyID FK
        int UserID FK
        nvarchar Role
        int InvitedBy FK
        datetime2 InvitedAt
        datetime2 JoinedAt
        nvarchar Status
        bit CanShareAccounts
        bit CanViewSharedAccounts
        bit CanInviteMembers
    }
    
    FamilySharedAccounts {
        int FamilyShareID PK
        int FamilyID FK
        int AccountID FK
        int SharedBy FK
        datetime2 SharedAt
        nvarchar ShareType
        datetime2 ExpiresAt
        bit IsActive
        nvarchar Notes
    }
    
    FamilyInvitations {
        int InvitationID PK
        int FamilyID FK
        int InviterUserID FK
        nvarchar InviteeEmail
        int InviteeUserID FK
        nvarchar InvitationCode UK
        nvarchar ProposedRole
        nvarchar Message
        datetime2 CreatedAt
        datetime2 ExpiresAt
        datetime2 AcceptedAt
        datetime2 RejectedAt
        nvarchar Status
    }
```

## Table Relationships Summary

### Primary Relationships

1. **Users → UserAccounts (1:Many)**
   - Each user can have multiple accounts
   - Cascade delete: When user is deleted, all accounts are deleted

2. **Users → Categories (1:Many)**
   - Each user can create multiple categories
   - Cascade delete: When user is deleted, all categories are deleted

3. **Categories → UserAccounts (1:Many)**
   - Each category can contain multiple accounts
   - Set NULL on delete: When category is deleted, accounts remain but category reference is cleared

4. **UserAccounts → PasswordHistory (1:Many)**
   - Each account maintains a history of password changes
   - Cascade delete: When account is deleted, all password history is deleted

### Family Sharing and Collaboration Relationships

5. **Users → Families (1:Many)**
   - Each user can create multiple family groups
   - Cascade delete: When creator is deleted, family is deleted

6. **Families → FamilyMembers (1:Many)**
   - Each family can have multiple members with different roles
   - Cascade delete: When family is deleted, all memberships are deleted

7. **Users → FamilyMembers (1:Many)**
   - Each user can be a member of multiple families
   - Cascade delete: When user is deleted, all family memberships are deleted

8. **Families → FamilySharedAccounts (1:Many)**
   - Each family can have multiple shared accounts
   - Cascade delete: When family is deleted, all shared account associations are deleted

9. **UserAccounts → FamilySharedAccounts (1:Many)**
   - Each account can be shared with multiple families
   - Cascade delete: When account is deleted, all family sharing associations are deleted

10. **Families → FamilyInvitations (1:Many)**
    - Each family can have multiple pending invitations
    - Cascade delete: When family is deleted, all invitations are deleted

### Vault Sharing and Collaboration Relationships

11. **Users → SharedVaults (1:Many)**
    - Each user can own multiple shared vaults
    - Cascade delete: When owner is deleted, vault is deleted

12. **SharedVaults → VaultMembers (1:Many)**
    - Each vault can have multiple members
    - Cascade delete: When vault is deleted, all memberships are deleted

13. **Users → VaultMembers (1:Many)**
    - Each user can be a member of multiple vaults
    - Cascade delete: When user is deleted, all vault memberships are deleted

14. **SharedVaults → VaultAccounts (1:Many)**
    - Each vault can contain multiple accounts
    - Cascade delete: When vault is deleted, all account associations are deleted

15. **UserAccounts → VaultAccounts (1:Many)**
    - Each account can be shared in multiple vaults
    - Cascade delete: When account is deleted, all vault associations are deleted

### Security and Audit Relationships

16. **Users → UserSessions (1:Many)**
    - Each user can have multiple active sessions
    - Cascade delete: When user is deleted, all sessions are deleted

17. **Users → AuditLogs (1:Many)**
    - Each user generates multiple audit log entries
    - Set NULL on delete: When user is deleted, logs remain for audit purposes

18. **Users → SecurityAlerts (1:Many)**
    - Each user can receive multiple security alerts
    - Cascade delete: When user is deleted, all alerts are deleted

19. **Users → UserPreferences (1:Many)**
    - Each user can have multiple preference settings
    - Cascade delete: When user is deleted, all preferences are deleted

## Key Constraints and Rules

### Unique Constraints
- Users.Email (unique)
- UserSessions.SessionToken (unique)
- SystemSettings.SettingKey (unique)
- Families.FamilyCode (unique)
- FamilyInvitations.InvitationCode (unique)
- VaultMembers(VaultID, UserID) (composite unique)
- VaultAccounts(VaultID, AccountID) (composite unique)
- FamilyMembers(FamilyID, UserID) (composite unique)
- FamilySharedAccounts(FamilyID, AccountID) (composite unique)
- UserPreferences(UserID, PreferenceKey) (composite unique)

### Foreign Key Constraints
- All foreign keys maintain referential integrity
- Cascade delete operations preserve data consistency
- Strategic use of SET NULL for audit trail preservation

### Check Constraints (to be implemented)
- Email format validation
- Password strength validation
- Permission level validation ('VIEW', 'EDIT', 'ADMIN')
- Status validation for vault memberships
- Family role validation ('ADMIN', 'PARENT', 'CHILD', 'MEMBER')
- Family member status validation ('PENDING', 'ACTIVE', 'SUSPENDED', 'LEFT')
- Family share type validation ('VIEW', 'USE', 'EDIT')
- Invitation status validation ('PENDING', 'ACCEPTED', 'REJECTED', 'EXPIRED')
- Severity level validation for alerts and logs

## Data Flow Diagram

```mermaid
flowchart TD
    A[User Registration] --> B[Users Table]
    B --> C[User Authentication]
    C --> D[UserSessions Table]
    
    D --> E[Create Account]
    E --> F[Categories Table]
    F --> G[UserAccounts Table]
    G --> H[PasswordHistory Table]
    
    G --> I[Share Account]
    I --> J[SharedVaults Table]
    J --> K[VaultMembers Table]
    K --> L[VaultAccounts Table]
    
    G --> M[Security Monitoring]
    M --> N[SecurityAlerts Table]
    
    C --> O[Activity Logging]
    O --> P[AuditLogs Table]
    
    B --> Q[User Preferences]
    Q --> R[UserPreferences Table]
    
    S[System Configuration] --> T[SystemSettings Table]
```

## Security Considerations in Design

### Data Encryption
- **UserAccounts.EncryptedPassword**: Encrypted using AES-256
- **PasswordHistory.EncryptedPassword**: Encrypted using AES-256
- **Users.TwoFactorSecret**: Encrypted storage for 2FA secrets

### Access Control
- Row-level security on UserAccounts table
- Vault permission levels enforce access control
- Audit trail for all sensitive operations

### Data Integrity
- Foreign key constraints maintain referential integrity
- Unique constraints prevent duplicate data
- Check constraints validate data formats and values

This comprehensive database design provides a secure, scalable foundation for the Account Management application while maintaining proper relationships and data integrity.