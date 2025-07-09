-- =============================================
-- Script: Create PayrollIntegration Table
-- Description: Creates the integration table for Business Central payroll data
-- Database: SAGEHRMIS
-- Server: 172.16.1.230
-- =============================================

USE [SAGEHRMIS]
GO

-- Check if table exists and drop if it does (uncomment if you want to recreate)
-- IF EXISTS (SELECT * FROM sysobjects WHERE name='PayrollIntegration' AND xtype='U')
-- BEGIN
--     DROP TABLE [dbo].[PayrollIntegration]
--     PRINT 'Existing PayrollIntegration table dropped'
-- END

-- Create the PayrollIntegration table
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='PayrollIntegration' AND xtype='U')
BEGIN
    CREATE TABLE [dbo].[PayrollIntegration] (
        [Id] int IDENTITY(1,1) NOT NULL,
        [Identifier] nvarchar(50) NOT NULL,
        [AccountNumber] nvarchar(20) NOT NULL,
        [Amount] decimal(18,2) NOT NULL,
        [Payee] nvarchar(150) NOT NULL,
        [PayrollPeriod] datetime NOT NULL,
        [Description] nvarchar(250) NULL,
        [TransactionType] nvarchar(50) NULL,
        [Department] nvarchar(50) NULL,
        [CostCenter] nvarchar(50) NULL,
        [CreatedDate] datetime NOT NULL DEFAULT GETDATE(),
        [UpdatedDate] datetime NULL,
        [IsProcessed] bit NOT NULL DEFAULT 0,
        [ProcessedDate] datetime NULL,
        [Notes] nvarchar(500) NULL,
        
        CONSTRAINT [PK_PayrollIntegration] PRIMARY KEY CLUSTERED ([Id] ASC)
    )
    
    PRINT 'PayrollIntegration table created successfully'
END
ELSE
BEGIN
    PRINT 'PayrollIntegration table already exists'
END

-- Create indexes for better performance
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_PayrollIntegration_Identifier')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_PayrollIntegration_Identifier] 
    ON [dbo].[PayrollIntegration] ([Identifier])
    
    PRINT 'Index IX_PayrollIntegration_Identifier created'
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_PayrollIntegration_PayrollPeriod')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_PayrollIntegration_PayrollPeriod] 
    ON [dbo].[PayrollIntegration] ([PayrollPeriod])
    
    PRINT 'Index IX_PayrollIntegration_PayrollPeriod created'
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_PayrollIntegration_CreatedDate')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_PayrollIntegration_CreatedDate] 
    ON [dbo].[PayrollIntegration] ([CreatedDate])
    
    PRINT 'Index IX_PayrollIntegration_CreatedDate created'
END

-- Grant permissions (adjust as needed for your environment)
-- GRANT SELECT, INSERT, UPDATE, DELETE ON [dbo].[PayrollIntegration] TO [your_bc_user]

-- Create a view for easy reporting (optional)
IF NOT EXISTS (SELECT * FROM sys.views WHERE name = 'vw_PayrollIntegrationSummary')
BEGIN
    EXEC('
    CREATE VIEW [dbo].[vw_PayrollIntegrationSummary]
    AS
    SELECT 
        [Identifier],
        [PayrollPeriod],
        COUNT(*) as RecordCount,
        SUM(CASE WHEN Amount > 0 THEN Amount ELSE 0 END) as TotalCredits,
        SUM(CASE WHEN Amount < 0 THEN ABS(Amount) ELSE 0 END) as TotalDebits,
        SUM(Amount) as NetAmount,
        MIN(CreatedDate) as FirstCreated,
        MAX(CreatedDate) as LastCreated,
        SUM(CASE WHEN IsProcessed = 1 THEN 1 ELSE 0 END) as ProcessedCount
    FROM [dbo].[PayrollIntegration]
    GROUP BY [Identifier], [PayrollPeriod]
    ')
    
    PRINT 'View vw_PayrollIntegrationSummary created'
END

-- Insert test data (optional - uncomment if you want sample data)
/*
INSERT INTO [dbo].[PayrollIntegration] 
([Identifier], [AccountNumber], [Amount], [Payee], [PayrollPeriod], [Description], [TransactionType], [Department], [CostCenter])
VALUES 
('TEST-2025-1', '1000', 50000.00, 'Test Employee 1', '2025-01-31', 'Basic Salary - January 2025', 'BASIC_SALARY', 'HR', 'ADMIN'),
('TEST-2025-1', '2100', -5000.00, 'Test Employee 1', '2025-01-31', 'Tax Deduction - January 2025', 'TAX', 'HR', 'ADMIN'),
('TEST-2025-1', '1200', -45000.00, 'Test Employee 1', '2025-01-31', 'Net Pay - January 2025', 'NET_PAY', 'HR', 'ADMIN')

PRINT 'Sample data inserted'
*/

-- Display table information
SELECT 
    'PayrollIntegration' as TableName,
    COUNT(*) as RecordCount,
    MIN(CreatedDate) as FirstRecord,
    MAX(CreatedDate) as LastRecord
FROM [dbo].[PayrollIntegration]

PRINT 'Setup completed successfully!'
PRINT 'Table: PayrollIntegration is ready for Business Central integration'
PRINT 'Server: 172.16.1.230'
PRINT 'Database: SAGEHRMIS'

GO
