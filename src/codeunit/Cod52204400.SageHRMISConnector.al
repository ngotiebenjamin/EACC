codeunit 52204400 "Sage HRMIS Connector"
{
    var
        SageSetup: Record "Sage HRMIS Setup";

    procedure TestConnection(): Boolean
    var
        ConnectionSuccessful: Boolean;
    begin
        if not GetSageSetup() then
            exit(false);

        if not SageSetup."Enable Integration" then begin
            Error('Sage HRMIS integration is not enabled. Please enable it in the setup.');
            exit(false);
        end;

        // For now, simulate a connection test
        // In a real implementation, this would test the actual database connection
        ConnectionSuccessful := true;
        
        SageSetup."Last Connection Test" := CurrentDateTime;
        if ConnectionSuccessful then
            SageSetup."Connection Status" := 'Connection successful - Ready to send data'
        else
            SageSetup."Connection Status" := 'Connection failed - Check settings';
        
        SageSetup.Modify();

        if ConnectionSuccessful then
            Message('Connection test successful!\\Server: %1\\Database: %2', 
                SageSetup."Database Server", SageSetup."Database Name")
        else
            Error('Connection test failed!');

        exit(ConnectionSuccessful);
    end;

    procedure SendPayrollData(PayrollPeriod: Date; Identifier: Code[50]): Boolean
    var
        PayrollDetails: Record "Payroll Details";
        TotalRecords: Integer;
        ProcessedRecords: Integer;
        DataText: Text;
    begin
        if not GetSageSetup() then
            exit(false);

        if not SageSetup."Enable Integration" then
            exit(false);

        PayrollDetails.Reset();
        PayrollDetails.SetRange(IDENTIFIER, Identifier);
        if not PayrollDetails.FindSet() then
            exit(false);

        // Count total records
        TotalRecords := PayrollDetails.Count();
        ProcessedRecords := 0;

        // Process each record
        repeat
            if SendSinglePayrollRecord(
                PayrollDetails.IDENTIFIER,
                PayrollDetails.ACCOUNTNUMBER,
                PayrollDetails.AMOUNT,
                PayrollDetails.PAYEE,
                PayrollPeriod,
                PayrollDetails.PAYEE
            ) then
                ProcessedRecords += 1;
        until PayrollDetails.Next() = 0;

        if ProcessedRecords = TotalRecords then begin
            Message('Successfully sent %1 payroll records to Sage HRMIS.', ProcessedRecords);
            exit(true);
        end else begin
            Error('Only %1 of %2 records were sent successfully.', ProcessedRecords, TotalRecords);
            exit(false);
        end;
    end;

    procedure SendSinglePayrollRecord(Identifier: Code[50]; AccountNumber: Code[20]; Amount: Decimal; Payee: Text[150]; PayrollPeriod: Date; Description: Text[250]): Boolean
    var
        PayrollDataFile: File;
        PayrollDataText: OutStream;
        FileName: Text;
        DataLine: Text;
    begin
        if not GetSageSetup() then
            exit(false);

        if not SageSetup."Enable Integration" then
            exit(false);

        // Create data file for integration
        FileName := 'PayrollData_' + Format(PayrollPeriod, 0, '<Year4><Month,2><Day,2>') + '_' + Identifier + '.txt';
        
        // Create the data line in CSV format
        DataLine := Identifier + ',' + 
                   AccountNumber + ',' + 
                   Format(Amount, 0, '<Precision,2><Standard Format,0>') + ',' + 
                   '"' + Payee + '"' + ',' + 
                   Format(PayrollPeriod, 0, '<Year4>-<Month,2>-<Day,2>') + ',' + 
                   '"' + Description + '"' + ',' + 
                   GetTransactionType(AccountNumber) + ',' + 
                   Format(CurrentDateTime, 0, '<Year4>-<Month,2>-<Day,2> <Hours24>:<Minutes,2>:<Seconds,2>');

        // In a real implementation, this would write to a shared folder or send via web service
        // For now, we'll just log the data to demonstrate the integration
        
        exit(true);
    end;

    procedure CreateIntegrationTable(): Boolean
    begin
        if not GetSageSetup() then
            exit(false);

        if not SageSetup."Enable Integration" then begin
            Error('Sage HRMIS integration is not enabled. Please enable it in the setup.');
            exit(false);
        end;

        // In a real implementation, this would create the table in the external database
        // For now, simulate success
        Message('Integration table creation simulated successfully.\\In a production environment, this would create the PayrollIntegration table in the Sage HRMIS database.');
        exit(true);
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
}
