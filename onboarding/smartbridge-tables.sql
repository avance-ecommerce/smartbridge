-- SmartBridge onboarding: bookkeeping tables.
-- Idempotent — safe to run repeatedly. Review freely: three small tables, no product data.
-- SmartBridge can also create these automatically on first run if its SQL user has DDL rights.

IF OBJECT_ID('dbo.SmartBridge_SyncState') IS NULL
CREATE TABLE dbo.SmartBridge_SyncState (
    [Key] NVARCHAR(64) NOT NULL PRIMARY KEY,
    [Value] NVARCHAR(400) NOT NULL
);

IF OBJECT_ID('dbo.SmartBridge_EntityHash') IS NULL
CREATE TABLE dbo.SmartBridge_EntityHash (
    Code NVARCHAR(128) NOT NULL PRIMARY KEY,
    Hash CHAR(64) NOT NULL,
    UpdatedUtc DATETIME2 NOT NULL CONSTRAINT DF_SmartBridge_EntityHash_Updated DEFAULT SYSUTCDATETIME()
);

IF OBJECT_ID('dbo.SmartBridge_FailedEntity') IS NULL
CREATE TABLE dbo.SmartBridge_FailedEntity (
    Code NVARCHAR(128) NOT NULL PRIMARY KEY,
    Message NVARCHAR(2000) NULL,
    FirstFailedUtc DATETIME2 NOT NULL CONSTRAINT DF_SmartBridge_FailedEntity_First DEFAULT SYSUTCDATETIME(),
    RetryCount INT NOT NULL CONSTRAINT DF_SmartBridge_FailedEntity_Retry DEFAULT 0
);
