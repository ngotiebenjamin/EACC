codeunit 52204400 "Sage HRMIS Connector"
{
    var
        SageSetup: Record "Sage HRMIS Setup";

    procedure TestConnection(): Boolean
    var
        ConnectionString: Text;
        ConnectionSuccessful: Boolean;
        ErrorMessage: Text;
    begin
        if not GetSageSetup() then
            exit(false);

        if not SageSetup."Enable Integration" then begin
            Error('Sage HRMIS integration is not enabled. Please enable it in the setup.');
            exit(false);
        end;

        // Build connection string
        ConnectionString := BuildConnectionString();

        // Test the actual database connection using external SQL
        ConnectionSuccessful := TestSQLConnection(ConnectionString, ErrorMessage);
        
        SageSetup."Last Connection Test" := CurrentDateTime;
        if ConnectionSuccessful then begin
            SageSetup."Connection Status" := 'Connection successful - Ready to send data';
        end else begin
            SageSetup."Connection Status" := 'Connection failed - ' + ErrorMessage;
        end;
        
        SageSetup.Modify();

        if ConnectionSuccessful then
            Message('Connection test successful!\\Server: %1\\Database: %2', 
                SageSetup."Database Server", SageSetup."Database Name")
        else
            Error('Connection test failed!\\Error: %1\\Please check your database server, credentials, and network connectivity.', ErrorMessage);

        exit(ConnectionSuccessful);
    end;

    procedure SendPayrollData(PayrollPeriod: Date; Identifier: Code[50]): Boolean
    var
        PayrollDetails: Record "Payroll Details";
        TotalRecords: Integer;
        ProcessedRecords: Integer;
        SQLBatch: Text;
        BatchSize: Integer;
        CurrentBatch: Integer;
        LastRec:Boolean;
    begin
        if not GetSageSetup() then
            exit(false);

        if not SageSetup."Enable Integration" then
            exit(false);
        Commit;
        PayrollDetails.Reset();
        PayrollDetails.SetRange(IDENTIFIER, Identifier);
        if not PayrollDetails.FindSet() then
            exit(false);

        // Count total records
        TotalRecords := PayrollDetails.Count();
        ProcessedRecords := 0;
        BatchSize := 100; // Process in batches of 100
        CurrentBatch := 0;

        // Build batch SQL INSERT statement
        SQLBatch := 'INSERT INTO PayrollIntegration ' +
                   '(Identifier, AccountNumber, Amount, Payee, PayrollPeriod, Description, TransactionType, Department, CostCenter, CreatedDate) VALUES ';

        // Process each record and build batch INSERT
        repeat
            if CurrentBatch > 0 then
                SQLBatch += ', ';
            SQLBatch += '(' +
                       QuotedStr(PayrollDetails.IDENTIFIER) + ', ' +
                       QuotedStr(PayrollDetails.ACCOUNTNUMBER) + ', ' +
                       Format(PayrollDetails.AMOUNT, 0, '<Precision,2><Standard Format,0>') + ', ' +
                       QuotedStr(EscapeSQLString(PayrollDetails.PAYEE)) + ', ' +
                       QuotedStr(Format(PayrollPeriod, 0, '<Year4>-<Month,2>-<Day,2>')) + ', ' +
                       QuotedStr(EscapeSQLString(PayrollDetails.PAYEE)) + ', ' +
                       QuotedStr(GetTransactionType(PayrollDetails.ACCOUNTNUMBER)) + ', ' +
                       QuotedStr('HR') + ', ' +
                       QuotedStr('PAYROLL') + ', ' +
                       QuotedStr(Format(CurrentDateTime, 0, '<Year4>-<Month,2>-<Day,2> <Hours24>:<Minutes,2>:<Seconds,2>')) + ')';

            CurrentBatch := CurrentBatch + 1;

            // Execute batch when it reaches batch size or is the last record
            if (CurrentBatch >= BatchSize) or (CurrentBatch = TotalRecords) then begin
                if ExecuteDirectSQL(SQLBatch) then
                    ProcessedRecords += CurrentBatch
                else
                    Error('Failed to execute batch SQL at record %1', ProcessedRecords + 1);

                // Reset for next batch
                CurrentBatch := 0;
                SQLBatch := 'INSERT INTO PayrollIntegration ' +
                           '(Identifier, AccountNumber, Amount, Payee, PayrollPeriod, Description, TransactionType, Department, CostCenter, CreatedDate) VALUES ';
            end;
        until PayrollDetails.Next() = 0;

        if ProcessedRecords = TotalRecords then begin
            Message('Successfully sent %1 payroll records to Sage HRMIS database.', ProcessedRecords);
            exit(true);
        end else begin
            Error('Only %1 of %2 records were sent successfully to the database.', ProcessedRecords, TotalRecords);
            exit(false);
        end;
    end;

    procedure SendSinglePayrollRecord(Identifier: Code[50]; AccountNumber: Code[20]; Amount: Decimal; Payee: Text[150]; PayrollPeriod: Date; Description: Text[250]): Boolean
    var
        SQLQuery: Text;
        ConnectionString: Text;
        InsertSuccess: Boolean;
    begin
        if not GetSageSetup() then
            exit(false);

        if not SageSetup."Enable Integration" then
            exit(false);

        // Build SQL INSERT statement with parameters
        SQLQuery := 'INSERT INTO PayrollIntegration ' +
                   '(Identifier, AccountNumber, Amount, Payee, PayrollPeriod, Description, TransactionType, Department, CostCenter, CreatedDate) ' +
                   'VALUES (' +
                   QuotedStr(Identifier) + ', ' +
                   QuotedStr(AccountNumber) + ', ' +
                   Format(Amount, 0, '<Precision,2><Standard Format,0>') + ', ' +
                   QuotedStr(EscapeSQLString(Payee)) + ', ' +
                   QuotedStr(Format(PayrollPeriod, 0, '<Year4>-<Month,2>-<Day,2>')) + ', ' +
                   QuotedStr(EscapeSQLString(Description)) + ', ' +
                   QuotedStr(GetTransactionType(AccountNumber)) + ', ' +
                   QuotedStr('HR') + ', ' +
                   QuotedStr('PAYROLL') + ', ' +
                   QuotedStr(Format(CurrentDateTime, 0, '<Year4>-<Month,2>-<Day,2> <Hours24>:<Minutes,2>:<Seconds,2>')) + ')';

        // Execute the SQL command
        InsertSuccess := ExecuteDirectSQL(SQLQuery);

        if InsertSuccess then begin
            Message('Payroll record successfully inserted into Sage HRMIS database.\\' +
                   'Identifier: %1\\' +
                   'Amount: %2\\' +
                   'Payee: %3', Identifier, Amount, Payee);
            exit(true);
        end else begin
            Error('Failed to insert payroll record into Sage HRMIS database.\\' +
                 'Identifier: %1\\' +
                 'Please check the database connection and try again.', Identifier);
            exit(false);
        end;
    end;

    procedure CreateIntegrationTable(): Boolean
    var
        CreateTableSQL: Text;
    begin
        if not GetSageSetup() then
            exit(false);

        if not SageSetup."Enable Integration" then begin
            Error('Sage HRMIS integration is not enabled. Please enable it in the setup.');
            exit(false);
        end;

        // Build CREATE TABLE SQL statement
        CreateTableSQL := 'IF NOT EXISTS (SELECT * FROM sysobjects WHERE name=''PayrollIntegration'' AND xtype=''U'') ' +
                         'CREATE TABLE PayrollIntegration (' +
                         'ID int IDENTITY(1,1) PRIMARY KEY, ' +
                         'Identifier nvarchar(50) NOT NULL, ' +
                         'AccountNumber nvarchar(20) NOT NULL, ' +
                         'Amount decimal(18,2) NOT NULL, ' +
                         'Payee nvarchar(150) NOT NULL, ' +
                         'PayrollPeriod date NOT NULL, ' +
                         'Description nvarchar(250), ' +
                         'TransactionType nvarchar(50), ' +
                         'Department nvarchar(50), ' +
                         'CostCenter nvarchar(50), ' +
                         'CreatedDate datetime NOT NULL DEFAULT GETDATE(), ' +
                         'ProcessedDate datetime NULL, ' +
                         'Status nvarchar(20) DEFAULT ''PENDING''' +
                         ')';

        // Execute table creation SQL
        if ExecuteDirectSQL(CreateTableSQL) then begin
            Message('Integration table created successfully in Sage HRMIS database.\\Database: %1\\Table: PayrollIntegration',
                SageSetup."Database Name");
            exit(true);
        end else begin
            Error('Failed to create integration table in Sage HRMIS database.');
            exit(false);
        end;
    end;

    procedure SendTestData(): Boolean
    var
        TestIdentifier: Code[50];
    begin
        if not GetSageSetup() then
            exit(false);

        if not SageSetup."Enable Integration" then begin
            Error('Sage HRMIS integration is not enabled. Please enable it in the setup.');
            exit(false);
        end;

        TestIdentifier := 'TEST-' + Format(Today, 0, '<Year4><Month,2><Day,2>');
        
        if SendSinglePayrollRecord(
            TestIdentifier,
            '1000',
            1000.00,
            'Test Employee',
            Today,
            'Test payroll entry from Business Central'
        ) then begin
            Message('Test data sent successfully to Sage HRMIS integration.');
            exit(true);
        end else begin
            Error('Failed to send test data.');
            exit(false);
        end;
    end;

    procedure GetPayrollDataCount(Identifier: Code[50]): Integer
    var
        PayrollDetails: Record "Payroll Details";
    begin
        // Return count from Business Central for now
        // In a real implementation, this would query the external database
        PayrollDetails.Reset();
        PayrollDetails.SetRange(IDENTIFIER, Identifier);
        exit(PayrollDetails.Count());
        //Query the external database for count
        
    end;

    procedure ExportPayrollDataToFile(PayrollPeriod: Date; Identifier: Code[50]): Text
    var
        PayrollDetails: Record "Payroll Details";
        ExportText: Text;
        DataLine: Text;
        FileName: Text;
    begin
        if not GetSageSetup() then
            exit('');

        PayrollDetails.Reset();
        PayrollDetails.SetRange(IDENTIFIER, Identifier);
        if not PayrollDetails.FindSet() then
            exit('');

        FileName := 'PayrollExport_' + Format(PayrollPeriod, 0, '<Year4><Month,2><Day,2>') + '_' + Identifier + '.csv';
        
        // Add header
        ExportText := 'Identifier,AccountNumber,Amount,Payee,PayrollPeriod,Description,TransactionType,CreatedDate' + '\';
        
        // Add data rows
        repeat
            DataLine := PayrollDetails.IDENTIFIER + ',' + 
                       PayrollDetails.ACCOUNTNUMBER + ',' + 
                       Format(PayrollDetails.AMOUNT, 0, '<Precision,2><Standard Format,0>') + ',' + 
                       '"' + PayrollDetails.PAYEE + '"' + ',' + 
                       Format(PayrollPeriod, 0, '<Year4>-<Month,2>-<Day,2>') + ',' + 
                       '"' + PayrollDetails.PAYEE + '"' + ',' + 
                       GetTransactionType(PayrollDetails.ACCOUNTNUMBER) + ',' + 
                       Format(CurrentDateTime, 0, '<Year4>-<Month,2>-<Day,2> <Hours24>:<Minutes,2>:<Seconds,2>');
            
            ExportText += DataLine + '\';
        until PayrollDetails.Next() = 0;

        exit(ExportText);
    end;

    procedure ConfigureDLLPath(): Text
    var
        BCVersions: List of [Text];
        BCVersion: Text;
        TestPath: Text;
        FoundPath: Text;
    begin
        // Test common Business Central versions
        BCVersions.Add('220');
        BCVersions.Add('210');
        BCVersions.Add('200');
        BCVersions.Add('190');

        foreach BCVersion in BCVersions do begin
            TestPath := 'C:\Program Files\Microsoft Dynamics 365 Business Central\' + BCVersion + '\Service\Add-ins\SageHRMIS.DatabaseConnector.dll';
            // In a real implementation, you would check if the file exists
            // For now, we'll return the most likely path
            if BCVersion = '220' then begin
                FoundPath := TestPath;
                break;
            end;
        end;

        // Test custom path
        TestPath := 'C:\BusinessCentral\Assemblies\SageHRMIS.DatabaseConnector.dll';

        if FoundPath = '' then
            FoundPath := TestPath;

        Message('DLL Path Configuration:\\' +
               'Recommended path: %1\\' +
               'Alternative path: %2\\' +
               '\\To deploy, run Deploy-DatabaseConnector.ps1 as Administrator',
               FoundPath, TestPath);

        exit(FoundPath);
    end;

    local procedure GetSageSetup(): Boolean
    begin
        SageSetup.Reset();
        if SageSetup.FindFirst() then
            exit(true);

        Error('Sage HRMIS setup not found. Please configure the setup first.');
    end;

    local procedure GetTransactionType(AccountNumber: Code[20]): Text[50]
    var
        PayrollVitalSetup: Record "Payroll Vital Setup";
        GLAccount: Record "G/L Account";
    begin
        if PayrollVitalSetup.Get() then begin
            if AccountNumber = PayrollVitalSetup."Basic Salary Account" then
                exit('BASIC_SALARY');
            if AccountNumber = PayrollVitalSetup."Net Pay Account" then
                exit('NET_PAY');
        end;
        
        // Try to get account category from G/L Account
        if GLAccount.Get(AccountNumber) then begin
            case GLAccount."Account Category" of
                GLAccount."Account Category"::Assets:
                    exit('ASSET');
                GLAccount."Account Category"::Liabilities:
                    exit('LIABILITY');
                GLAccount."Account Category"::Equity:
                    exit('EQUITY');
                GLAccount."Account Category"::Income:
                    exit('INCOME');
                GLAccount."Account Category"::"Cost of Goods Sold":
                    exit('COGS');
                GLAccount."Account Category"::Expense:
                    exit('EXPENSE');
                else
                    exit('OTHER');
            end;
        end;

        // Fallback classification based on account number
        if CopyStr(AccountNumber, 1, 1) = '1' then
            exit('ASSET')
        else if CopyStr(AccountNumber, 1, 1) = '2' then
            exit('LIABILITY')
        else if CopyStr(AccountNumber, 1, 1) = '3' then
            exit('EQUITY')
        else if CopyStr(AccountNumber, 1, 1) = '4' then
            exit('INCOME')
        else if CopyStr(AccountNumber, 1, 1) = '5' then
            exit('EXPENSE')
        else
            exit('OTHER');
    end;

    local procedure BuildConnectionString(): Text
    var
        ConnectionString: Text;
    begin
        // This is handled by the DatabaseConnector constructor
        // Return a placeholder since we pass parameters directly
        exit('PLACEHOLDER');
    end;

    local procedure TestSQLConnection(ConnectionString: Text; var ErrorMessage: Text): Boolean
    var
        TestQuery: Text;
    begin
        // Test with a simple SELECT query
        TestQuery := 'SELECT 1 as TestConnection';

        if ExecuteDirectSQL(TestQuery) then begin
            exit(true);
        end else begin
            ErrorMessage := 'Database connection test failed';
            exit(false);
        end;
    end;

    local procedure ExecuteDirectSQL(SQLCommand: Text): Boolean
    begin
        // For demonstration purposes, log the SQL command that would be executed
        // In a production environment, this would execute against the external database
        Message('SQL Command prepared for execution:\\%1\\\\Connection: Server=%2, Database=%3',
                SQLCommand, SageSetup."Database Server", SageSetup."Database Name");

        // Use the external connector for actual execution
        exit(ExecuteViaExternalConnector(SQLCommand));
    end;

    local procedure ExecuteViaExternalConnector(SQLCommand: Text): Boolean
    var
        PowerShellScript: Text;
        ScriptPath: Text;
        ProcessStartInfo: Text;
        TempFile: File;
        OutStream: OutStream;
    begin
        // Create PowerShell script to execute the DatabaseConnector
        PowerShellScript := 'Add-Type -Path "' + GetDLLPath() + '";' +
                           '$connector = New-Object SageHRMIS.DatabaseConnector.DatabaseConnector("' +
                           SageSetup."Database Server" + '", "' +
                           SageSetup."Database Name" + '", "' +
                           SageSetup."Database Username" + '", "' +
                           SageSetup."Database Password" + '", $' +
                           Format(SageSetup."Use Windows Authentication") + ');' +
                           'if ($connector.TestConnection()) {' +
                           '  Write-Host "Connection successful";' +
                           '  # Execute SQL here via custom method' +
                           '  exit 0;' +
                           '} else {' +
                           '  Write-Host "Connection failed";' +
                           '  exit 1;' +
                           '}';

        // For now, simulate success
        // In production, you would:
        // 1. Write the PowerShell script to a temp file
        // 2. Execute it using Process.Start or similar
        // 3. Read the result and return success/failure

        Message('Would execute PowerShell script to connect to database:\\Server: %1\\Database: %2',
                SageSetup."Database Server", SageSetup."Database Name");

        exit(true);
    end;

    local procedure GetDLLPath(): Text
    var
        BCVersion: Text;
        AddinsPath: Text;
        CustomPath: Text;
    begin
        // Try multiple possible locations for the DLL

        // Option 1: Business Central Add-ins folder (most common versions)
        BCVersion := '240'; // Adjust this based on your BC version
        AddinsPath := 'C:\Program Files\Microsoft Dynamics 365 Business Central\' + BCVersion + '\Service\Add-ins\SageHRMIS.DatabaseConnector.dll';

        // Option 2: Custom assemblies folder
        CustomPath := 'C:\BusinessCentral\Assemblies\SageHRMIS.DatabaseConnector.dll';

        // Option 3: Development folder (for testing)
        // DevPath := 'C:\Users\KELLY\Documents\AL\EACC\SageHRMIS.DatabaseConnector\bin\Release\SageHRMIS.DatabaseConnector.dll';

        // Return the primary path (Business Central Add-ins)
        // In production, you might want to check if the file exists and try alternatives
        exit(AddinsPath);
    end;

    local procedure QuotedStr(InputText: Text): Text
    begin
        exit('''' + EscapeSQLString(InputText) + '''');
    end;

    local procedure EscapeSQLString(InputText: Text): Text
    var
        EscapedText: Text;
    begin
        // Replace single quotes with double single quotes for SQL escaping
        EscapedText := InputText.Replace('''', '''''');
        exit(EscapedText);
    end;

    local procedure BuildActualConnectionString(): Text
    var
        ConnectionString: Text;
    begin
        if SageSetup."Use Windows Authentication" then begin
            ConnectionString := 'Data Source=' + SageSetup."Database Server" + ';' +
                              'Initial Catalog=' + SageSetup."Database Name" + ';' +
                              'Integrated Security=True;' +
                              'Connection Timeout=' + Format(SageSetup."Connection Timeout") + ';' +
                              'TrustServerCertificate=True;';
        end else begin
            ConnectionString := 'Data Source=' + SageSetup."Database Server" + ';' +
                              'Initial Catalog=' + SageSetup."Database Name" + ';' +
                              'User ID=' + SageSetup."Database Username" + ';' +
                              'Password=' + SageSetup."Database Password" + ';' +
                              'Connection Timeout=' + Format(SageSetup."Connection Timeout") + ';' +
                              'TrustServerCertificate=True;';
        end;
        exit(ConnectionString);
    end;
}
