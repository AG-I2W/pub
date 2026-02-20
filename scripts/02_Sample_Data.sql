-- =============================================
-- Account Management Sample Data Script
-- Version: 1.0
-- Date: October 16, 2025
-- Description: Inserts sample data for testing and demonstration
-- =============================================

USE AccountManagement;
GO

-- =============================================
-- SAMPLE USERS
-- =============================================

-- Insert sample users (passwords are hashed for 'password123')
INSERT INTO Users (Email, FirstName, LastName, PasswordHash, Salt, EmailVerified, PreferredLanguage, TimeZone)
VALUES 
    ('john.doe@example.com', 'John', 'Doe', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LeJCrBxr6CgeFJvFW', 'salt123', 1, 'en', 'America/New_York'),
    ('jane.smith@example.com', 'Jane', 'Smith', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LeJCrBxr6CgeFJvFW', 'salt456', 1, 'en', 'America/Los_Angeles'),
    ('mike.wilson@example.com', 'Mike', 'Wilson', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LeJCrBxr6CgeFJvFW', 'salt789', 1, 'en', 'Europe/London'),
    ('sarah.johnson@example.com', 'Sarah', 'Johnson', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LeJCrBxr6CgeFJvFW', 'salt101', 1, 'en', 'Australia/Sydney'),
    ('david.brown@example.com', 'David', 'Brown', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LeJCrBxr6CgeFJvFW', 'salt202', 1, 'es', 'Europe/Madrid');

-- =============================================
-- SAMPLE CATEGORIES
-- =============================================

-- Categories for John Doe (UserID: 1)
INSERT INTO Categories (UserID, CategoryName, Description, Color, IconName, SortOrder)
VALUES 
    (1, 'Personal', 'Personal accounts and services', '#2196F3', 'person', 1),
    (1, 'Work', 'Work-related accounts', '#4CAF50', 'work', 2),
    (1, 'Banking', 'Financial and banking accounts', '#FF9800', 'account_balance', 3),
    (1, 'Social Media', 'Social networking platforms', '#E91E63', 'share', 4),
    (1, 'Development', 'Development tools and platforms', '#9C27B0', 'code', 5);

-- Categories for Jane Smith (UserID: 2)
INSERT INTO Categories (UserID, CategoryName, Description, Color, IconName, SortOrder)
VALUES 
    (2, 'Personal', 'Personal accounts', '#2196F3', 'person', 1),
    (2, 'Shopping', 'E-commerce and shopping sites', '#FF5722', 'shopping_cart', 2),
    (2, 'Entertainment', 'Streaming and entertainment', '#673AB7', 'movie', 3),
    (2, 'Health', 'Health and fitness apps', '#009688', 'fitness_center', 4);

-- Categories for Mike Wilson (UserID: 3)
INSERT INTO Categories (UserID, CategoryName, Description, Color, IconName, SortOrder)
VALUES 
    (3, 'Business', 'Business and professional accounts', '#607D8B', 'business', 1),
    (3, 'Finance', 'Investment and financial accounts', '#795548', 'trending_up', 2),
    (3, 'Travel', 'Travel and booking accounts', '#3F51B5', 'flight', 3);

-- =============================================
-- SAMPLE USER ACCOUNTS
-- =============================================

-- Accounts for John Doe (UserID: 1)
INSERT INTO UserAccounts (UserID, CategoryID, AccountName, ServiceName, Username, Email, EncryptedPassword, WebsiteURL, Notes, Tags, IsFavorite, PasswordStrength)
VALUES 
    (1, 1, 'Gmail Personal', 'Google Gmail', 'john.doe', 'john.doe@gmail.com', 'ENCRYPTED_PASSWORD_1', 'https://gmail.com', 'Primary email account', 'email,google,personal', 1, 4),
    (1, 2, 'Office 365', 'Microsoft Office', 'john.doe@company.com', 'john.doe@company.com', 'ENCRYPTED_PASSWORD_2', 'https://office.com', 'Work email and office suite', 'work,microsoft,email', 1, 5),
    (1, 3, 'Chase Bank', 'JPMorgan Chase', 'johndoe123', 'john.doe@gmail.com', 'ENCRYPTED_PASSWORD_3', 'https://chase.com', 'Primary banking account', 'banking,finance', 1, 5),
    (1, 4, 'Facebook', 'Meta Facebook', 'john.doe.profile', 'john.doe@gmail.com', 'ENCRYPTED_PASSWORD_4', 'https://facebook.com', 'Social media profile', 'social,facebook', 0, 3),
    (1, 5, 'GitHub', 'GitHub', 'johndoe-dev', 'john.doe@gmail.com', 'ENCRYPTED_PASSWORD_5', 'https://github.com', 'Development repositories', 'development,git,code', 1, 4),
    (1, 5, 'Stack Overflow', 'Stack Overflow', 'john_doe_dev', 'john.doe@gmail.com', 'ENCRYPTED_PASSWORD_6', 'https://stackoverflow.com', 'Developer Q&A platform', 'development,qa', 0, 3);

-- Accounts for Jane Smith (UserID: 2)
INSERT INTO UserAccounts (UserID, CategoryID, AccountName, ServiceName, Username, Email, EncryptedPassword, WebsiteURL, Notes, Tags, IsFavorite, PasswordStrength)
VALUES 
    (2, 5, 'Personal Gmail', 'Google Gmail', 'jane.smith', 'jane.smith@gmail.com', 'ENCRYPTED_PASSWORD_7', 'https://gmail.com', 'Personal email', 'email,personal', 1, 4),
    (2, 6, 'Amazon', 'Amazon', 'janesmith2024', 'jane.smith@gmail.com', 'ENCRYPTED_PASSWORD_8', 'https://amazon.com', 'Online shopping account', 'shopping,amazon', 1, 3),
    (2, 7, 'Netflix', 'Netflix', 'jane.smith.family', 'jane.smith@gmail.com', 'ENCRYPTED_PASSWORD_9', 'https://netflix.com', 'Family streaming account', 'entertainment,streaming', 1, 3),
    (2, 8, 'MyFitnessPal', 'MyFitnessPal', 'janefit2024', 'jane.smith@gmail.com', 'ENCRYPTED_PASSWORD_10', 'https://myfitnesspal.com', 'Fitness tracking app', 'health,fitness', 0, 2);

-- Accounts for Mike Wilson (UserID: 3)
INSERT INTO UserAccounts (UserID, CategoryID, AccountName, ServiceName, Username, Email, EncryptedPassword, WebsiteURL, Notes, Tags, IsFavorite, PasswordStrength)
VALUES 
    (3, 9, 'LinkedIn', 'LinkedIn', 'mike-wilson-pro', 'mike.wilson@example.com', 'ENCRYPTED_PASSWORD_11', 'https://linkedin.com', 'Professional networking', 'business,networking', 1, 4),
    (3, 10, 'E*TRADE', 'E*TRADE', 'mwilson_invest', 'mike.wilson@example.com', 'ENCRYPTED_PASSWORD_12', 'https://etrade.com', 'Investment account', 'finance,investing', 1, 5),
    (3, 11, 'Expedia', 'Expedia', 'mike.wilson.travel', 'mike.wilson@example.com', 'ENCRYPTED_PASSWORD_13', 'https://expedia.com', 'Travel booking account', 'travel,booking', 0, 3);

-- =============================================
-- SAMPLE FAMILIES
-- =============================================

-- Family created by John Doe
INSERT INTO Families (FamilyName, Description, CreatedBy, FamilyCode, MaxMembers)
VALUES 
    ('Doe Family', 'The Doe family account sharing group', 1, 'FAM001234', 8),
    ('Smith-Johnson Family', 'Extended family group for sharing services', 2, 'FAM567890', 6);

-- Family created by Mike Wilson
INSERT INTO Families (FamilyName, Description, CreatedBy, FamilyCode, MaxMembers)
VALUES 
    ('Wilson Household', 'Immediate family sharing group', 3, 'FAM123456', 5);

-- =============================================
-- SAMPLE FAMILY MEMBERS
-- =============================================

-- Doe Family members (FamilyID: 1)
INSERT INTO FamilyMembers (FamilyID, UserID, Role, InvitedBy, JoinedAt, Status, CanShareAccounts, CanViewSharedAccounts, CanInviteMembers)
VALUES 
    (1, 1, 'ADMIN', 1, GETUTCDATE(), 'ACTIVE', 1, 1, 1),  -- John Doe (creator)
    (1, 4, 'PARENT', 1, GETUTCDATE(), 'ACTIVE', 1, 1, 1),  -- Sarah Johnson
    (1, 5, 'CHILD', 1, GETUTCDATE(), 'ACTIVE', 0, 1, 0);   -- David Brown

-- Smith-Johnson Family members (FamilyID: 2)
INSERT INTO FamilyMembers (FamilyID, UserID, Role, InvitedBy, JoinedAt, Status, CanShareAccounts, CanViewSharedAccounts, CanInviteMembers)
VALUES 
    (2, 2, 'ADMIN', 2, GETUTCDATE(), 'ACTIVE', 1, 1, 1),  -- Jane Smith (creator)
    (2, 4, 'MEMBER', 2, GETUTCDATE(), 'ACTIVE', 1, 1, 0);  -- Sarah Johnson

-- Wilson Household members (FamilyID: 3)
INSERT INTO FamilyMembers (FamilyID, UserID, Role, InvitedBy, JoinedAt, Status, CanShareAccounts, CanViewSharedAccounts, CanInviteMembers)
VALUES 
    (3, 3, 'ADMIN', 3, GETUTCDATE(), 'ACTIVE', 1, 1, 1),  -- Mike Wilson (creator)
    (3, 1, 'MEMBER', 3, GETUTCDATE(), 'ACTIVE', 1, 1, 0);  -- John Doe

-- =============================================
-- SAMPLE FAMILY SHARED ACCOUNTS
-- =============================================

-- Accounts shared in Doe Family
INSERT INTO FamilySharedAccounts (FamilyID, AccountID, SharedBy, ShareType, Notes)
VALUES 
    (1, 9, 1, 'USE', 'Family Netflix account - everyone can use'),     -- Netflix from Jane's accounts
    (1, 1, 1, 'VIEW', 'Emergency contact email access'),               -- John's Gmail
    (1, 8, 4, 'USE', 'Family Amazon Prime account');                   -- Amazon from Jane's accounts

-- Accounts shared in Smith-Johnson Family
INSERT INTO FamilySharedAccounts (FamilyID, AccountID, SharedBy, ShareType, Notes)
VALUES 
    (2, 7, 2, 'USE', 'Shared personal Gmail for family communications'), -- Jane's Gmail
    (2, 9, 2, 'USE', 'Family streaming service');                        -- Netflix

-- Accounts shared in Wilson Household
INSERT INTO FamilySharedAccounts (FamilyID, AccountID, SharedBy, ShareType, Notes)
VALUES 
    (3, 13, 3, 'VIEW', 'Travel planning account'),                      -- Expedia
    (3, 2, 1, 'VIEW', 'Work calendar access for family scheduling');     -- John's Office 365

-- =============================================
-- SAMPLE FAMILY INVITATIONS
-- =============================================

-- Pending invitations
INSERT INTO FamilyInvitations (FamilyID, InviterUserID, InviteeEmail, InvitationCode, ProposedRole, Message, Status)
VALUES 
    (1, 1, 'spouse.doe@example.com', 'INV123456789', 'PARENT', 'Join our family account sharing group!', 'PENDING'),
    (2, 2, 'cousin.smith@example.com', 'INV987654321', 'MEMBER', 'Welcome to our extended family group', 'PENDING'),
    (3, 3, 'partner.wilson@example.com', 'INV456789123', 'PARENT', 'Please join our household sharing', 'PENDING');

-- Expired invitation example
INSERT INTO FamilyInvitations (FamilyID, InviterUserID, InviteeEmail, InvitationCode, ProposedRole, Message, Status, ExpiresAt)
VALUES 
    (1, 1, 'old.invite@example.com', 'INV000000001', 'MEMBER', 'This invitation has expired', 'EXPIRED', DATEADD(DAY, -1, GETUTCDATE()));

-- =============================================
-- SAMPLE SHARED VAULTS
-- =============================================

-- Shared vault owned by John Doe
INSERT INTO SharedVaults (VaultName, Description, OwnerUserID)
VALUES 
    ('Development Team', 'Shared accounts for development team', 1),
    ('Family Accounts', 'Family shared streaming and services', 1);

-- Shared vault owned by Mike Wilson
INSERT INTO SharedVaults (VaultName, Description, OwnerUserID)
VALUES 
    ('Business Partners', 'Shared business accounts', 3);

-- =============================================
-- SAMPLE VAULT MEMBERS
-- =============================================

-- Members for Development Team vault
INSERT INTO VaultMembers (VaultID, UserID, PermissionLevel, InvitedBy, AcceptedAt, Status)
VALUES 
    (1, 2, 'EDIT', 1, GETUTCDATE(), 'ACCEPTED'),  -- Jane Smith
    (1, 5, 'VIEW', 1, GETUTCDATE(), 'ACCEPTED');  -- David Brown

-- Members for Family Accounts vault
INSERT INTO VaultMembers (VaultID, UserID, PermissionLevel, InvitedBy, AcceptedAt, Status)
VALUES 
    (2, 4, 'EDIT', 1, GETUTCDATE(), 'ACCEPTED');  -- Sarah Johnson

-- Members for Business Partners vault
INSERT INTO VaultMembers (VaultID, UserID, PermissionLevel, InvitedBy, AcceptedAt, Status)
VALUES 
    (3, 1, 'ADMIN', 3, GETUTCDATE(), 'ACCEPTED'),  -- John Doe
    (3, 4, 'VIEW', 3, NULL, 'PENDING');            -- Sarah Johnson (pending)

-- =============================================
-- SAMPLE VAULT ACCOUNTS
-- =============================================

-- Add accounts to Development Team vault
INSERT INTO VaultAccounts (VaultID, AccountID, AddedBy)
VALUES 
    (1, 5, 1),  -- GitHub account
    (1, 6, 1);  -- Stack Overflow account

-- Add accounts to Family Accounts vault
INSERT INTO VaultAccounts (VaultID, AccountID, AddedBy)
VALUES 
    (2, 9, 1);  -- Netflix account (from Jane's accounts)

-- =============================================
-- SAMPLE PASSWORD HISTORY
-- =============================================

-- Password history for some accounts
INSERT INTO PasswordHistory (AccountID, EncryptedPassword)
VALUES 
    (1, 'OLD_ENCRYPTED_PASSWORD_1_V1'),
    (1, 'OLD_ENCRYPTED_PASSWORD_1_V2'),
    (3, 'OLD_ENCRYPTED_PASSWORD_3_V1'),
    (5, 'OLD_ENCRYPTED_PASSWORD_5_V1');

-- =============================================
-- SAMPLE USER SESSIONS
-- =============================================

-- Active sessions for users
INSERT INTO UserSessions (UserID, SessionToken, IPAddress, UserAgent, DeviceInfo, Location, ExpiresAt)
VALUES 
    (1, 'session_token_john_1', '192.168.1.100', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', 'Windows 10 Desktop', 'New York, NY', DATEADD(HOUR, 24, GETUTCDATE())),
    (2, 'session_token_jane_1', '192.168.1.101', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36', 'MacBook Pro', 'Los Angeles, CA', DATEADD(HOUR, 24, GETUTCDATE())),
    (3, 'session_token_mike_1', '10.0.0.50', 'Mozilla/5.0 (iPhone; CPU iPhone OS 15_0 like Mac OS X) AppleWebKit/605.1.15', 'iPhone 13', 'London, UK', DATEADD(HOUR, 24, GETUTCDATE()));

-- =============================================
-- SAMPLE AUDIT LOGS
-- =============================================

-- Sample audit log entries
INSERT INTO AuditLogs (UserID, Action, EntityType, EntityID, Details, IPAddress, UserAgent, Severity)
VALUES 
    (1, 'USER_LOGIN', 'User', 1, '{"loginTime": "2025-10-16T10:00:00Z", "method": "password"}', '192.168.1.100', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)', 'INFO'),
    (1, 'ACCOUNT_CREATED', 'UserAccount', 1, '{"accountName": "Gmail Personal", "serviceName": "Google Gmail"}', '192.168.1.100', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)', 'INFO'),
    (2, 'USER_LOGIN', 'User', 2, '{"loginTime": "2025-10-16T11:30:00Z", "method": "password"}', '192.168.1.101', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)', 'INFO'),
    (1, 'VAULT_CREATED', 'SharedVault', 1, '{"vaultName": "Development Team", "memberCount": 0}', '192.168.1.100', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)', 'INFO'),
    (3, 'PASSWORD_CHANGED', 'UserAccount', 12, '{"accountName": "E*TRADE", "strengthScore": 5}', '10.0.0.50', 'Mozilla/5.0 (iPhone; CPU iPhone OS 15_0)', 'INFO'),
    (1, 'FAMILY_CREATED', 'Family', 1, '{"familyName": "Doe Family", "familyCode": "FAM001234"}', '192.168.1.100', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)', 'INFO'),
    (1, 'FAMILY_MEMBER_INVITED', 'FamilyMember', 2, '{"inviteeEmail": "sarah.johnson@example.com", "role": "PARENT"}', '192.168.1.100', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)', 'INFO'),
    (4, 'FAMILY_MEMBER_JOINED', 'FamilyMember', 2, '{"familyName": "Doe Family", "role": "PARENT"}', '192.168.1.105', 'Mozilla/5.0 (Android 12; Mobile)', 'INFO'),
    (1, 'ACCOUNT_SHARED_FAMILY', 'FamilySharedAccount', 1, '{"accountName": "Netflix", "familyName": "Doe Family", "shareType": "USE"}', '192.168.1.100', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)', 'INFO'),
    (2, 'FAMILY_CREATED', 'Family', 2, '{"familyName": "Smith-Johnson Family", "familyCode": "FAM567890"}', '192.168.1.101', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)', 'INFO');

-- =============================================
-- SAMPLE SECURITY ALERTS
-- =============================================

-- Sample security alerts
INSERT INTO SecurityAlerts (UserID, AlertType, Title, Message, Severity, IsRead, RelatedEntityType, RelatedEntityID)
VALUES 
    (2, 'WEAK_PASSWORD', 'Weak Password Detected', 'Your MyFitnessPal account has a weak password. Consider updating it to a stronger one.', 'MEDIUM', 0, 'UserAccount', 10),
    (1, 'PASSWORD_EXPIRY', 'Password Expiring Soon', 'Your Chase Bank password will expire in 7 days. Please update it soon.', 'LOW', 1, 'UserAccount', 3),
    (3, 'SUSPICIOUS_LOGIN', 'Unusual Login Activity', 'A login was detected from an unusual location: Tokyo, Japan', 'HIGH', 0, 'User', 3),
    (2, 'SHARED_ACCOUNT_ACCESS', 'Shared Account Accessed', 'Netflix account was accessed by a vault member', 'INFO', 1, 'UserAccount', 9),
    (1, 'FAMILY_MEMBER_JOINED', 'New Family Member', 'Sarah Johnson has joined your Doe Family group', 'INFO', 0, 'Family', 1),
    (4, 'FAMILY_ACCOUNT_SHARED', 'Account Shared With You', 'John Doe shared Netflix account with Doe Family', 'INFO', 0, 'FamilySharedAccount', 1),
    (1, 'FAMILY_INVITATION_PENDING', 'Pending Family Invitation', 'You have a pending invitation to join Wilson Household', 'LOW', 0, 'FamilyInvitation', 3),
    (2, 'FAMILY_MEMBER_LEFT', 'Family Member Left', 'A member has left your Smith-Johnson Family group', 'WARNING', 1, 'Family', 2);

-- =============================================
-- SAMPLE USER PREFERENCES
-- =============================================

-- User preferences for customization
INSERT INTO UserPreferences (UserID, PreferenceKey, PreferenceValue)
VALUES 
    (1, 'THEME', 'dark'),
    (1, 'DASHBOARD_LAYOUT', 'grid'),
    (1, 'PASSWORD_GENERATOR_LENGTH', '16'),
    (1, 'AUTO_LOGOUT_MINUTES', '30'),
    (1, 'EMAIL_NOTIFICATIONS', 'true'),
    (1, 'FAMILY_NOTIFICATIONS', 'true'),
    (1, 'FAMILY_SHARE_ALERTS', 'true'),
    (2, 'THEME', 'light'),
    (2, 'DASHBOARD_LAYOUT', 'list'),
    (2, 'PASSWORD_GENERATOR_LENGTH', '12'),
    (2, 'EMAIL_NOTIFICATIONS', 'false'),
    (2, 'FAMILY_NOTIFICATIONS', 'true'),
    (3, 'THEME', 'auto'),
    (3, 'PASSWORD_GENERATOR_LENGTH', '20'),
    (3, 'AUTO_LOGOUT_MINUTES', '15'),
    (3, 'SHOW_PASSWORD_STRENGTH', 'true'),
    (3, 'FAMILY_SHARE_ALERTS', 'false'),
    (4, 'FAMILY_NOTIFICATIONS', 'true'),
    (4, 'FAMILY_CHILD_MODE', 'false'),
    (5, 'FAMILY_CHILD_MODE', 'true'),
    (5, 'FAMILY_RESTRICTED_SHARING', 'true');

-- =============================================
-- UPDATE STATISTICS AND LAST ACCESS TIMES
-- =============================================

-- Update some last accessed times to make data more realistic
UPDATE UserAccounts 
SET LastAccessedAt = DATEADD(DAY, -1, GETUTCDATE())
WHERE AccountID IN (1, 3, 5, 7, 11);

UPDATE UserAccounts 
SET LastAccessedAt = DATEADD(HOUR, -6, GETUTCDATE())
WHERE AccountID IN (2, 6, 8);

UPDATE UserAccounts 
SET LastAccessedAt = DATEADD(MINUTE, -30, GETUTCDATE())
WHERE AccountID IN (9, 12);

-- Set password expiry dates for some accounts
UPDATE UserAccounts 
SET PasswordExpiryDate = DATEADD(DAY, 7, GETUTCDATE())
WHERE AccountID = 3; -- Chase Bank

UPDATE UserAccounts 
SET PasswordExpiryDate = DATEADD(DAY, 30, GETUTCDATE())
WHERE AccountID = 2; -- Office 365

-- =============================================
-- CREATE SAMPLE QUERIES FOR TESTING
-- =============================================

PRINT 'Sample data inserted successfully!';
PRINT '';
PRINT 'Sample Users Created:';
PRINT '- john.doe@example.com (5 categories, 6 accounts)';
PRINT '- jane.smith@example.com (4 categories, 4 accounts)';
PRINT '- mike.wilson@example.com (3 categories, 3 accounts)';
PRINT '- sarah.johnson@example.com';
PRINT '- david.brown@example.com';
PRINT '';
PRINT 'Sample Shared Vaults:';
PRINT '- Development Team (Owner: John Doe)';
PRINT '- Family Accounts (Owner: John Doe)';
PRINT '- Business Partners (Owner: Mike Wilson)';
PRINT '';
PRINT 'You can now test the application with this sample data!';

-- =============================================
-- VERIFICATION QUERIES
-- =============================================

-- Show user account counts
SELECT 
    u.Email,
    u.FirstName + ' ' + u.LastName AS FullName,
    COUNT(ua.AccountID) AS AccountCount,
    COUNT(DISTINCT c.CategoryID) AS CategoryCount
FROM Users u
LEFT JOIN UserAccounts ua ON u.UserID = ua.UserID AND ua.IsActive = 1
LEFT JOIN Categories c ON u.UserID = c.UserID
WHERE u.IsActive = 1
GROUP BY u.UserID, u.Email, u.FirstName, u.LastName
ORDER BY AccountCount DESC;

-- Show vault membership summary
SELECT 
    sv.VaultName,
    u.FirstName + ' ' + u.LastName AS Owner,
    COUNT(vm.VaultMemberID) AS MemberCount,
    COUNT(va.VaultAccountID) AS SharedAccountCount
FROM SharedVaults sv
INNER JOIN Users u ON sv.OwnerUserID = u.UserID
LEFT JOIN VaultMembers vm ON sv.VaultID = vm.VaultID AND vm.Status = 'ACCEPTED'
LEFT JOIN VaultAccounts va ON sv.VaultID = va.VaultID
WHERE sv.IsActive = 1
GROUP BY sv.VaultID, sv.VaultName, u.FirstName, u.LastName
ORDER BY MemberCount DESC;

-- Show family membership summary
SELECT 
    f.FamilyName,
    u.FirstName + ' ' + u.LastName AS Creator,
    f.FamilyCode,
    COUNT(fm.FamilyMemberID) AS MemberCount,
    COUNT(fsa.FamilyShareID) AS SharedAccountCount
FROM Families f
INNER JOIN Users u ON f.CreatedBy = u.UserID
LEFT JOIN FamilyMembers fm ON f.FamilyID = fm.FamilyID AND fm.Status = 'ACTIVE'
LEFT JOIN FamilySharedAccounts fsa ON f.FamilyID = fsa.FamilyID AND fsa.IsActive = 1
WHERE f.IsActive = 1
GROUP BY f.FamilyID, f.FamilyName, f.FamilyCode, u.FirstName, u.LastName
ORDER BY MemberCount DESC;

-- Show family shared accounts detail
SELECT 
    f.FamilyName,
    ua.AccountName,
    ua.ServiceName,
    fsa.ShareType,
    u.FirstName + ' ' + u.LastName AS SharedBy,
    fsa.SharedAt,
    fsa.Notes
FROM FamilySharedAccounts fsa
INNER JOIN Families f ON fsa.FamilyID = f.FamilyID
INNER JOIN UserAccounts ua ON fsa.AccountID = ua.AccountID
INNER JOIN Users u ON fsa.SharedBy = u.UserID
WHERE fsa.IsActive = 1
ORDER BY f.FamilyName, fsa.SharedAt DESC;

GO