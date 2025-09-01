codeunit 52203502 "Post Payroll"
{
    trigger OnRun()
    begin

    end;

    Procedure PostPayroll(PayrollPeriod: Date; PostingDate: Date)
    var
        PayrollVitalSetup: Record "Payroll Vital Setup";
        JournalBatch: Code[10];
        JournalTemplate: Code[10];
        IanSoftFactory: Codeunit IanSoftFactory;
        PayrollTransactions: Record "Payroll Transaction Code";
        EmployeePostingGroup: Record "Employee Posting Group";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        TypeOfEmployee: Text;
        DocNo: Code[20];
        LineNo: Integer;
        //PostingDate: Date;
        Dim1: Code[20];
        Dim2: Code[20];
        Dim3: Code[20];
        GenJnlLine: Record "Gen. Journal Line";
        GenJnlTemplate: Record "Gen. Journal Template";
        ConfirmManagement: Codeunit "Confirm Management";
        IDENTIFIER: Code[50];
        MyAmount: Decimal;
    begin
        IF PostingDate = 0D then
            PostingDate := CalcDate('CM', PayrollPeriod);
        IDENTIFIER := Format(Date2DMY(PayrollPeriod, 3)) + '-' + Format(Date2DMY(PayrollPeriod, 2));
        InitPayrollHeader(IDENTIFIER, PayrollPeriod);
        ClearPayrollDetails(IDENTIFIER);
        PayrollVitalSetup.Get();
        PayrollVitalSetup.TestField("Payroll Journal");
        PayrollVitalSetup.TestField("Payroll Journal Batch");
        JournalBatch := PayrollVitalSetup."Payroll Journal Batch";
        JournalTemplate := PayrollVitalSetup."Payroll Journal";
        Dim1 := PayrollVitalSetup."Payroll Dimension 1 Code";
        Dim2 := PayrollVitalSetup."Payroll Dimension 2 Code";
        IanSoftFactory.IanCreateGeneralJournalBatch(JournalTemplate, JournalBatch);
        IanSoftFactory.IanDeleteGeneralJournalLines(JournalTemplate, JournalBatch);
        LineNo := 1;
        DocNo := FORMAT(PayrollPeriod);
        // PayrollPeriodTransaction.CalcFields("Type of Employee");
        // TypeOfEmployee := Format(PayrollPeriodTransaction."Type of Employee");

        // PostBasicSalary(TypeOfEmployee, PayrollPeriod, JournalTemplate, JournalBatch, PostingDate, Dim1, Dim2, LineNo, IDENTIFIER);
        // PostEarnings(TypeOfEmployee, PayrollPeriod, JournalTemplate, JournalBatch, PostingDate, Dim1, Dim2, LineNo, IDENTIFIER);
        PostDeductions(TypeOfEmployee, PayrollPeriod, JournalTemplate, JournalBatch, PostingDate, Dim1, Dim2, LineNo, IDENTIFIER);
        // // PostEmployerAmounts(PayrollPeriod,JournalTemplate,JournalBatch,PostingDate,Dim1,Dim2,LineNo);
        PostNetPay(TypeOfEmployee, PayrollPeriod, JournalTemplate, JournalBatch, PostingDate, Dim1, Dim2, LineNo, IDENTIFIER);

        // Send data to Sage HRMIS if integration is enabled
        SendToSage(IDENTIFIER, PayrollPeriod, JournalTemplate, JournalBatch, PostingDate, Dim1, Dim2);


        GenJnlLine.RESET();
        GenJnlLine.SETRANGE("Journal Template Name", JournalTemplate);
        GenJnlLine.SETRANGE("Journal Batch Name", JournalBatch);
        if GenJnlLine.FindSet() then begin
            if ConfirmManagement.GetResponseOrDefault('Payroll journal for the period ' + format(PayrollPeriod, 0, '<month text> <year4>') + ' has been created. Do you want to open it?', true) then begin
                GenJnlTemplate.RESET();
                GenJnlTemplate.SETRANGE(Name, JournalTemplate);
                GenJnlTemplate.FindFirst();
                RunTemplateJournalPage(GenJnlTemplate, GenJnlLine);
            end;
        end;
    end;

    Procedure ClearPayrollDetails(IDENTIFIER: Code[50])
    Var
        PayrollDetails: Record "Payroll Details";
    begin

    end;

    Procedure InitPayrollHeader(IDENTIFIER: Code[50]; PayrollPeriod: Date)
    var
        PayrollHeader: Record "Payroll Header";
    begin
        PayrollHeader.RESET();
        PayrollHeader.SETRANGE(IDENTIFIER, IDENTIFIER);
        if not PayrollHeader.FindFirst() then begin
            PayrollHeader.INIT;
            PayrollHeader."HDATE" := Today;
            PayrollHeader."PMONTH" := Date2DMY(PayrollPeriod, 2);
            PayrollHeader."PYEAR" := Date2DMY(PayrollPeriod, 3);
            PayrollHeader." DESCRIPTION" := 'Payroll for the month of ' + format(PayrollPeriod, 0, '<month text> <year4>');
            PayrollHeader."HTYPE" := 1;
            PayrollHeader."IDENTIFIER" := IDENTIFIER;
            PayrollHeader.INSERT(TRUE);
        end;
    end;

    Procedure InsertPayrollDetails(IDENTIFIER: Code[50]; PayrollPeriod: Date; AccountNo: Code[20]; Amount: Decimal; Payee: Text[150])
    var
        PayrollDetails: Record "Payroll Details";
    begin
        PayrollDetails.Init();
        PayrollDetails."IDENTIFIER" := IDENTIFIER;
        PayrollDetails."ACCOUNTNUMBER" := AccountNo;
        PayrollDetails."AMOUNT" := Amount;
        PayrollDetails."PAYEE" := Payee;
        PayrollDetails.INSERT(TRUE);
    end;

    Procedure PostEarnings(Typeofemployee: Text; PayrollPeriod: Date; JournalTemplate: Code[10]; JournalBatch: Code[10]; PostingDate: Date; Dim1: Code[20]; Dim2: Code[20]; Var LineNo: Integer; IDENTIFIER: Code[50]);
    var
        PayrollTransactions: Record "Payroll Transaction Code";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        IansoftFactory: Codeunit IanSoftFactory;
        AccountType: Enum "Gen. Journal Account Type";
        ParentTransaction: Record "Payroll Parent Transaction";
        CurTransAmount: Decimal;
        Emp: Record Employee;
    begin
        CurTransAmount := 0;
        ParentTransaction.RESET();
        ParentTransaction.SETRANGE("Transaction Type", ParentTransaction."Transaction Type"::Income);
        if ParentTransaction.FindSet() then begin
            repeat
                CurTransAmount := 0;
                PayrollTransactions.RESET();
                PayrollTransactions.SETRANGE("Transaction Type", PayrollTransactions."Transaction Type"::Income);
                PayrollTransactions.SETRANGE("Non-Cash Benefit", false);
                PayrollTransactions.SETRANGE("Parent Transaction Code", ParentTransaction."Transaction Code");
                if PayrollTransactions.FindSet() then begin
                    repeat
                        PayrollPeriodTransaction.RESET();
                        PayrollPeriodTransaction.SETRANGE("Payroll Period", PayrollPeriod);
                        PayrollPeriodTransaction.SETRANGE("Transaction Code", PayrollTransactions."Transaction Code");
                        IF PayrollPeriodTransaction.FindSet() then begin
                            repeat
                                Emp.Reset();
                                Emp.Setfilter("Type of Employee", Typeofemployee);
                                Emp.SETRANGE("No.", PayrollPeriodTransaction."Employee Code");
                                if Emp.FindFirst() then
                                    CurTransAmount += Round(PayrollPeriodTransaction.Amount, 0.1, '=');
                            until PayrollPeriodTransaction.Next() = 0;
                        end;

                    until PayrollTransactions.Next() = 0;
                end;
                if CurTransAmount <> 0 then begin
                    CurTransAmount := Round(CurTransAmount, 0.1, '=');
                    LineNo := LineNo + 1;
                    IansoftFactory.FnCreateGnlJournalLine(JournalTemplate, JournalBatch, format(PayrollPeriod), LineNo, AccountType::"G/L Account", ParentTransaction."G/L Account", PostingDate, CurTransAmount, Dim1, Dim2, '', ParentTransaction."Transaction Name" + '-' + format(PayrollPeriod, 0, '<month text> <year4>'), '', '');
                    InsertPayrollDetails(IDENTIFIER, PayrollPeriod, ParentTransaction."G/L Account", CurTransAmount, ParentTransaction."Transaction Name" + '-' + format(PayrollPeriod, 0, '<month text> <year4>'));
                end;
            until ParentTransaction.Next() = 0;
        end;
        // PayrollTransactions.RESET();
        // PayrollTransactions.SETRANGE("Transaction Type",PayrollTransactions."Transaction Type"::Income);
        // PayrollTransactions.SETRANGE("Non-Cash Benefit",false);
        // if PayrollTransactions.FindSet() then begin
        //     repeat
        //         PayrollPeriodTransaction.RESET();
        //         PayrollPeriodTransaction.SETRANGE("Payroll Period",PayrollPeriod);
        //         PayrollPeriodTransaction.SETRANGE("Transaction Code",PayrollTransactions."Transaction Code");
        //         IF PayrollPeriodTransaction.FindSet() then begin
        //             PayrollPeriodTransaction.CalcSums(Amount);
        //             if  PayrollPeriodTransaction.Amount <> 0 then begin
        //             LineNo := LineNo + 1;
        //             IansoftFactory.FnCreateGnlJournalLine(JournalTemplate,JournalBatch,format(PayrollPeriod),LineNo,AccountType::"G/L Account",PayrollTransactions."GL Account",PostingDate,PayrollPeriodTransaction.Amount,Dim1,Dim2,'',PayrollTransactions."Transaction Name"+ '-' +format(PayrollPeriod, 0, '<month text> <year4>'),'','');
        //             InsertPayrollDetails(IDENTIFIER,PayrollPeriod,PayrollTransactions."GL Account",PayrollPeriodTransaction.Amount,PayrollTransactions."Transaction Name"+ '-' +format(PayrollPeriod, 0, '<month text> <year4>'));
        //             end;
        //         end;
        //     until PayrollTransactions.Next() = 0;
        // end;
    end;

    Procedure PostDeductions(Typeofemployee: Text; PayrollPeriod: Date; JournalTemplate: Code[10]; JournalBatch: Code[10]; PostingDate: Date; Dim1: Code[20]; Dim2: Code[20]; Var LineNo: Integer; IDENTIFIER: Code[50]);
    var
        PayrollTransactions: Record "Payroll Transaction Code";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        IansoftFactory: Codeunit IanSoftFactory;
        AccountType: Enum "Gen. Journal Account Type";
        ParentTransaction: Record "Payroll Parent Transaction";
        CurTransAmount: Decimal;
        Emp: Record Employee;

    begin
        CurTransAmount := 0;
        ParentTransaction.RESET();
        ParentTransaction.SETRANGE("Transaction Type", ParentTransaction."Transaction Type"::Deduction);
        if ParentTransaction.FindSet() then begin
            repeat
                CurTransAmount := 0;
                PayrollTransactions.RESET();
                PayrollTransactions.SETRANGE("Transaction Type", PayrollTransactions."Transaction Type"::Deduction);
                PayrollTransactions.SETRANGE("Parent Transaction Code", ParentTransaction."Transaction Code");
                if PayrollTransactions.FindSet() then begin
                    repeat
                        PayrollPeriodTransaction.RESET();
                        PayrollPeriodTransaction.SETRANGE("Payroll Period", PayrollPeriod);
                        PayrollPeriodTransaction.SETRANGE("Transaction Code", PayrollTransactions."Transaction Code");
                        IF PayrollPeriodTransaction.FindSet() then begin
                            repeat
                                Emp.Reset();
                                Emp.Setfilter("Type of Employee", Typeofemployee);
                                Emp.SETRANGE("No.", PayrollPeriodTransaction."Employee Code");
                                if Emp.FindFirst() then
                                    CurTransAmount += PayrollPeriodTransaction.Amount;
                            until PayrollPeriodTransaction.Next() = 0;
                        end;

                    until PayrollTransactions.Next() = 0;
                end;
                if CurTransAmount <> 0 then begin
                    LineNo := LineNo + 1;
                    CurTransAmount := Round(CurTransAmount, 0.1, '='); // Ensure amount is rounded to 2 decimal places
                    IansoftFactory.FnCreateGnlJournalLine(JournalTemplate, JournalBatch, format(PayrollPeriod), LineNo, AccountType::"G/L Account", ParentTransaction."G/L Account", PostingDate, CurTransAmount * -1, Dim1, Dim2, '', ParentTransaction."Transaction Name" + '-' + format(PayrollPeriod, 0, '<month text> <year4>'), '', '');
                    InsertPayrollDetails(IDENTIFIER, PayrollPeriod, ParentTransaction."G/L Account", CurTransAmount * -1, ParentTransaction."Transaction Name" + '-' + format(PayrollPeriod, 0, '<month text> <year4>'));
                end;
            until ParentTransaction.Next() = 0;
        end;
        // PayrollTransactions.RESET();
        // PayrollTransactions.SETRANGE("Transaction Type",PayrollTransactions."Transaction Type"::Deduction);
        // if PayrollTransactions.FindSet() then begin
        //     repeat
        //         PayrollPeriodTransaction.RESET();
        //         PayrollPeriodTransaction.SETRANGE("Payroll Period",PayrollPeriod);
        //         PayrollPeriodTransaction.SETRANGE("Transaction Code",PayrollTransactions."Transaction Code");

        //         IF PayrollPeriodTransaction.FindSet() then begin
        //             PayrollPeriodTransaction.CalcSums(Amount);
        //             if  PayrollPeriodTransaction.Amount <> 0 then begin
        //             LineNo := LineNo + 1;
        //             IansoftFactory.FnCreateGnlJournalLine(JournalTemplate,JournalBatch,format(PayrollPeriod),LineNo,AccountType::"G/L Account",PayrollTransactions."GL Account",PostingDate,PayrollPeriodTransaction.Amount*-1,Dim1,Dim2,'',PayrollTransactions."Transaction Name"+ '-' +format(PayrollPeriod, 0, '<month text> <year4>'),'','');
        //             InsertPayrollDetails(IDENTIFIER,PayrollPeriod,PayrollTransactions."GL Account",PayrollPeriodTransaction.Amount*-1,PayrollTransactions."Transaction Name"+ '-' +format(PayrollPeriod, 0, '<month text> <year4>'));
        //             end;
        //         end;
        //     until PayrollTransactions.Next() = 0;
        // end;
    end;

    Procedure PostEmployerAmounts(PayrollPeriod: Date; JournalTemplate: Code[10]; JournalBatch: Code[10]; PostingDate: Date; Dim1: Code[20]; Dim2: Code[20]; Var LineNo: Integer);
    var
        PayrollTransactions: Record "Payroll Transaction Code";
        PayrollEmployerTransaction: Record "Payroll Employer Transaction";
        AccountType: Enum "Gen. Journal Account Type";
        PayrollVitalSetup: Record "Payroll Vital Setup";
        IansoftFactory: Codeunit IanSoftFactory;
    begin
        PayrollTransactions.RESET();
        PayrollTransactions.SetFilter("Transaction Type", '=%1|=%2', PayrollTransactions."Transaction Type"::"Company Deduction", PayrollTransactions."Transaction Type"::Deduction);
        if PayrollTransactions.FindSet() then begin
            repeat
                PayrollEmployerTransaction.RESET();
                PayrollEmployerTransaction.SETRANGE("Payroll Period", PayrollPeriod);
                PayrollEmployerTransaction.SETRANGE("Transaction Code", PayrollTransactions."Transaction Code");
                IF PayrollEmployerTransaction.FindSet() then begin
                    PayrollEmployerTransaction.CalcSums(Amount);
                    if PayrollEmployerTransaction.Amount <> 0 then begin
                        LineNo := LineNo + 1;
                        IansoftFactory.FnCreateGnlJournalLine(JournalTemplate, JournalBatch, format(PayrollPeriod), LineNo, AccountType::"G/L Account", PayrollTransactions."GL Account", PostingDate, PayrollEmployerTransaction.Amount * -1, Dim1, Dim2, '', PayrollTransactions."Transaction Name" + '-' + format(PayrollPeriod, 0, '<month text> <year4>'), '', '');
                    end;
                end;
            until PayrollTransactions.Next() = 0;
        end;
    end;

    // local Procedure PostBasicSalary(PayrollPeriod: Date; JournalTemplate: Code[10]; JournalBatch: Code[10]; PostingDate: Date; Dim1: Code[20]; Dim2: Code[20]; Var LineNo: Integer; IDENTIFIER: Code[50]);
    // var
    // PayrollPeriodTransaction: Record "Payroll Period Transaction";
    // IansoftFactory: Codeunit IanSoftFactory;
    // AccountType: Enum "Gen. Journal Account Type";
    // PayrollVitalSetup: Record "Payroll Vital Setup";
    // AccountNo: Code[20];
    //     BasicPay: Decimal;
    //     GLAccount: Record "G/L Account";
    // begin
    //     PayrollVitalSetup.Get();
    //     PayrollVitalSetup.TestField("Basic Salary Account");
    //     AccountNo := PayrollVitalSetup."Basic Salary Account";
    //     BasicPay := 0;
    //     GLAccount.Reset();
    //     if GLAccount.FindSet() then begin
    //         repeat
    //         BasicPay := 0;
    //             PayrollPeriodTransaction.RESET();
    //             PayrollPeriodTransaction.SETRANGE("Payroll Period", PayrollPeriod);
    //             PayrollPeriodTransaction.SETRANGE("Transaction Code", 'BPAY');
    //             PayrollPeriodTransaction.SETRANGE("GL Account", GLAccount."No.");
    //             IF PayrollPeriodTransaction.FindSet() then begin
    //                 repeat
    //                     /// PayrollPeriodTransaction.CalcSums(Amount);
    //                     BasicPay += Round(PayrollPeriodTransaction.Amount, 0.1, '=');
    //                 until PayrollPeriodTransaction.Next() = 0;
    //             end;
    //                         LineNo := LineNo + 1;
    //                         AccountNo := GLAccount."No.";
    //         IansoftFactory.FnCreateGnlJournalLine(JournalTemplate, JournalBatch, format(PayrollPeriod), LineNo, AccountType::"G/L Account", AccountNo, PostingDate, BasicPay, Dim1, Dim2, '', 'Basic Salaries ' + format(PayrollPeriod, 0, '<month text> <year4>'), '', '');
    //         InsertPayrollDetails(IDENTIFIER,PayrollPeriod,AccountNo,BasicPay,'Basic Salaries '+format(PayrollPeriod, 0, '<month text> <year4>'));
    //         until GLAccount.next() = 0;
    //     end; 
    // end;
    Procedure PostBasicSalary(Typeofemployee: Text; PayrollPeriod: Date; JournalTemplate: Code[10]; JournalBatch: Code[10]; PostingDate: Date; Dim1: Code[20]; Dim2: Code[20]; Var LineNo: Integer; IDENTIFIER: Code[50]);
    var
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        IansoftFactory: Codeunit IanSoftFactory;
        AccountType: Enum "Gen. Journal Account Type";
        PayrollVitalSetup: Record "Payroll Vital Setup";
        AccountNo: Code[20];
        BasicPay: Decimal;
        Emp: Record Employee;
    begin
        PayrollVitalSetup.Get();
        PayrollVitalSetup.TestField("Basic Salary Account");
        AccountNo := PayrollVitalSetup."Basic Salary Account";
        BasicPay := 0;
        Emp.Reset();
        Emp.Setfilter("Type of Employee", Typeofemployee);
        if Emp.FindSet() then begin
            repeat
                PayrollPeriodTransaction.RESET();
                PayrollPeriodTransaction.SETRANGE("Payroll Period", PayrollPeriod);
                PayrollPeriodTransaction.SETRANGE("Transaction Code", 'BPAY');
                PayrollPeriodTransaction.SETRANGE("Employee Code", Emp."No.");
                IF PayrollPeriodTransaction.FindSet() then begin
                    repeat
                        /// PayrollPeriodTransaction.CalcSums(Amount);
                        BasicPay += Round(PayrollPeriodTransaction.Amount, 0.05, '>');
                    until PayrollPeriodTransaction.Next() = 0;
                end;
            until Emp.Next() = 0;
        end;
        LineNo := LineNo + 1;
        IansoftFactory.FnCreateGnlJournalLine(JournalTemplate, JournalBatch, format(PayrollPeriod), LineNo, AccountType::"G/L Account", AccountNo, PostingDate, BasicPay, Dim1, Dim2, '', 'Basic Salaries ' + format(PayrollPeriod, 0, '<month text> <year4>'), '', '');
        InsertPayrollDetails(IDENTIFIER, PayrollPeriod, AccountNo, BasicPay, 'Basic Salaries ' + format(PayrollPeriod, 0, '<month text> <year4>'));
    end;

    procedure PostNetPay(Typeofemployee: Text; PayrollPeriod: Date; JournalTemplate: Code[10]; JournalBatch: Code[10]; PostingDate: Date; Dim1: Code[20]; Dim2: Code[20]; Var LineNo: Integer; IDENTIFIER: Code[50]);
    var
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        IansoftFactory: Codeunit IanSoftFactory;
        AccountType: Enum "Gen. Journal Account Type";
        PayrollVitalSetup: Record "Payroll Vital Setup";
        AccountNo: Code[20];
        Emp: Record Employee;
        NetPay: Decimal;
    begin
        PayrollVitalSetup.Get();
        PayrollVitalSetup.TestField("Net Pay Account");
        AccountNo := PayrollVitalSetup."Net Pay Account";
        NetPay := 0;
        Emp.Reset();
        Emp.Setfilter("Type of Employee", Typeofemployee);
        if Emp.FindSet() then
            repeat
                PayrollPeriodTransaction.RESET();
                PayrollPeriodTransaction.SETRANGE("Payroll Period", PayrollPeriod);
                PayrollPeriodTransaction.SETRANGE("Transaction Code", 'NPAY');
                PayrollPeriodTransaction.SETRANGE("Employee Code", Emp."No.");
                IF PayrollPeriodTransaction.FindFirst() then begin
                    NetPay += PayrollPeriodTransaction.Amount;
                end;
            until Emp.Next() = 0;
        LineNo := LineNo + 1;
        IansoftFactory.FnCreateGnlJournalLine(JournalTemplate, JournalBatch, format(PayrollPeriod), LineNo, AccountType::"G/L Account", AccountNo, PostingDate, NetPay * -1, Dim1, Dim2, '', 'Net Pay ' + format(PayrollPeriod, 0, '<month text> <year4>'), '', '');
        InsertPayrollDetails(IDENTIFIER, PayrollPeriod, AccountNo, NetPay * -1, 'Net Pay ' + format(PayrollPeriod, 0, '<month text> <year4>'));
    end;

    procedure RunTemplateJournalPage(var GenJnlTemplate: Record "Gen. Journal Template"; var GenJnlLine: Record "Gen. Journal Line")
    var
        IsHandled: Boolean;
        OpenFromBatch: Boolean;
    begin
        IsHandled := false;
        if IsHandled then
            exit;
        OpenFromBatch := true;
        GenJnlLine.FilterGroup := 2;
        GenJnlLine.SetRange("Journal Template Name", GenJnlTemplate.Name);
        GenJnlLine.FilterGroup := 0;
        if OpenFromBatch then begin
            GenJnlLine."Journal Template Name" := '';
            PAGE.Run(GenJnlTemplate."Page ID", GenJnlLine);
        end;
    end;

    Procedure SendToSage(IDENTIFIER: Code[50]; PayrollPeriod: Date; JournalTemplate: Code[10]; JournalBatch: Code[10]; PostingDate: Date; Dim1: Code[20]; Dim2: Code[20]);
    var
        SageConnector: Codeunit "Sage HRMIS Connector";
        SageSetup: Record "Sage HRMIS Setup";
        LineNo: Integer;
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        // Check if Sage integration is enabled
        SageSetup.Reset();
        if SageSetup.FindFirst() then begin
            if SageSetup."Enable Integration" then begin
                if SageSetup."Auto Send Payroll Data" then begin
                    // Automatically send data
                    if not SageConnector.SendPayrollData(PayrollPeriod, IDENTIFIER) then
                        Message('Failed to send payroll data to Sage HRMIS. You can manually send it later from the Sage HRMIS Setup page.');
                end else begin
                    // Ask user if they want to send data
                    if ConfirmManagement.GetResponseOrDefault('Do you want to send payroll data to Sage HRMIS database?', false) then begin
                        if not SageConnector.SendPayrollData(PayrollPeriod, IDENTIFIER) then
                            Error('Failed to send payroll data to Sage HRMIS database.');
                    end;
                end;
            end;
        end;
    end;



    Procedure RemoveCommasFromAmount(Amount: Decimal): Text
    var
        TempAmount: Text;
        CleanAmount: Decimal;
    begin
        CleanAmount := 0;
        TempAmount := Format(Amount);
        TempAmount := StrSubstNo(TempAmount, ',', '');

        exit(TempAmount);
    end;
}
