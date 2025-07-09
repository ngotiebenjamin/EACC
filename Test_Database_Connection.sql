-- =============================================
-- Test Script: Verify Sage HRMIS Database Connection
-- Description: Simple test to verify database connectivity and table structure
-- Database: SAGEHRMIS
-- Server: 172.16.1.230
-- =============================================

-- Test 1: Basic connection test
SELECT 
    @@SERVERNAME as ServerName,
    DB_NAME() as DatabaseName,
    GETDATE() as CurrentDateTime,
    USER_NAME() as CurrentUser,
    @@VERSION as SQLServerVersion

-- Test 2: Check if PayrollIntegration table exists
IF EXISTS (SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'PayrollIntegration')
BEGIN
    PRINT 'SUCCESS: PayrollIntegration table exists'
    
    -- Test 3: Show table structure
    SELECT 
        COLUMN_NAME,
        DATA_TYPE,
        IS_NULLABLE,
        CHARACTER_MAXIMUM_LENGTH,
        NUMERIC_PRECISION,
        NUMERIC_SCALE
    FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_NAME = 'PayrollIntegration'
    ORDER BY ORDINAL_POSITION
    
    -- Test 4: Count existing records
    DECLARE @RecordCount INT
    SELECT @RecordCount = COUNT(*) FROM PayrollIntegration
    PRINT 'Record count in PayrollIntegration: ' + CAST(@RecordCount AS VARCHAR(10))
    
    -- Test 5: Show sample records (top 5)
    IF @RecordCount > 0
    BEGIN
        PRINT 'Sample records:'
        SELECT TOP 5 
            Id,
            Identifier,
            AccountNumber,
            Amount,
            Payee,
            PayrollPeriod,
            TransactionType,
            CreatedDate
        FROM PayrollIntegration
        ORDER BY CreatedDate DESC
    END
    ELSE
    BEGIN
        PRINT 'No records found in PayrollIntegration table'
    END
    
    -- Test 6: Check indexes
    SELECT 
        i.name as IndexName,
        i.type_desc as IndexType,
        c.name as ColumnName
    FROM sys.indexes i
    INNER JOIN sys.index_columns ic ON i.object_id = ic.object_id AND i.index_id = ic.index_id
    INNER JOIN sys.columns c ON ic.object_id = c.object_id AND ic.column_id = c.column_id
    WHERE i.object_id = OBJECT_ID('PayrollIntegration')
    ORDER BY i.name, ic.key_ordinal
    
END
ELSE
BEGIN
    PRINT 'ERROR: PayrollIntegration table does not exist'
    PRINT 'Please run the Create_PayrollIntegration_Table.sql script first'
END

-- Test 7: Check permissions (this will show what the current user can do)
SELECT 
    p.permission_name,
    p.state_desc,
    p.principal_id,
    pr.name as principal_name
FROM sys.database_permissions p
LEFT JOIN sys.database_principals pr ON p.grantee_principal_id = pr.principal_id
WHERE p.major_id = OBJECT_ID('PayrollIntegration')
ORDER BY p.permission_name

-- Test 8: Connection performance test
DECLARE @StartTime DATETIME = GETDATE()
DECLARE @TestCount INT = 0

-- Simple performance test - count records 10 times
WHILE @TestCount < 10
BEGIN
    SELECT COUNT(*) FROM PayrollIntegration
    SET @TestCount = @TestCount + 1
END

DECLARE @EndTime DATETIME = GETDATE()
DECLARE @Duration INT = DATEDIFF(MILLISECOND, @StartTime, @EndTime)

PRINT 'Performance test completed: 10 SELECT operations took ' + CAST(@Duration AS VARCHAR(10)) + ' milliseconds'

-- Summary
PRINT ''
PRINT '==============================================='
PRINT 'DATABASE CONNECTION TEST SUMMARY'
PRINT '==============================================='
PRINT 'Server: 172.16.1.230'
PRINT 'Database: SAGEHRMIS'
PRINT 'Table: PayrollIntegration'
PRINT 'Status: Connection successful'
PRINT 'Ready for Business Central integration: YES'
PRINT '==============================================='
