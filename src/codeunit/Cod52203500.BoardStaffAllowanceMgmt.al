codeunit 52203500 "Board_Staff Allowance Mgmt"
{
    trigger OnRun()
    begin
    end;

    var
        IanSoftFactory: Codeunit IanSoftFactory;
        GenJournalLine: Record "Gen. Journal Line";
        // UserPostingBatches: Record "User Posting Batches";
        RequestLines: Record "Request Lines";
        TaxAccount: Code[30];
        AllowanceTaxSetUp: Record "Allowance Tax Set Up";
        VATSetup: Record "VAT Setup";

    [IntegrationEvent(false, false)]
    [Scope('Onprem')]
    procedure IanOnPostBoard_Staff(var RequestHeader: Record "Request Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnBeforePostBoard_Staff(var RequestHeader: Record "Request Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnAfterPostBoard_Staff(var RequestHeader: Record "Request Header")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Board_Staff Allowance Mgmt", 'IanOnPostBoard_Staff', '', false, false)]
    local procedure IanPostBoard_Staff(var RequestHeader: Record "Request Header")
    var
        Jtemplate: Code[40];
        JBatch: Code[40];
        LineNo: Integer;
        Employee: Record Employee;
        ReqL: Record "Request Lines";
        //InvestmentManagement: Codeunit "Investment Management";
        CReditAc: Code[20];
        LinN: Integer;
        LineN: Integer;
    begin
        IanOnBeforePostBoard_Staff(RequestHeader);

        // IF UserPostingBatches.GET(USERID) THEN BEGIN
        //     UserPostingBatches.TESTFIELD("General Jounral");
        //     UserPostingBatches.TESTFIELD("General Journal Batch");
        //     Jtemplate := UserPostingBatches."General Jounral";
        //     JBatch := UserPostingBatches."General Journal Batch";
        // END ELSE BEGIN
        //     MESSAGE('Please contact your system administrator to create you a posting bacth');
        //     EXIT;
        // END;
        Jtemplate := 'GENERAL';
        JBatch := 'PAYROLL';

        RequestHeader.CALCFIELDS("Net Allowance", "AHL Amount");
        RequestHeader.TESTFIELD("Paying Bank");
        //TESTFIELD("Employee No.");

        IanSoftFactory.IanCreateGeneralJournalBatch(Jtemplate, JBatch);

        IanSoftFactory.IanDeleteGeneralJournalLines(Jtemplate, JBatch);

        LineNo := 1;

        IanSoftFactory.FnCreateGnlJournalLine(Jtemplate, JBatch, RequestHeader."No.", LineNo, RequestHeader."Account Type",
                                               RequestHeader."Paying Bank", RequestHeader."Posting Date", -RequestHeader."Net Allowance", RequestHeader."Global Dimension 1 Code", RequestHeader."Global Dimension 2 Code",
                                               '', 'Allowance for Emp ' + FORMAT(RequestHeader.Purpose) + ' for ' + FORMAT(RequestHeader.Purpose), RequestHeader."Pay Mode", RequestHeader."Currency Code", GenJournalLine."Applies-to Doc. Type"::" ", '', RequestHeader."Exchange Rate Factor"
                                               , '');

        LineNo := LineNo + 1;
        If RequestHeader."AHL Amount" <> 0 then
            AllowanceTaxSetUp.Reset();
        AllowanceTaxSetUp.SetFilter("AHL Liability", '<>%1', '');
        if AllowanceTaxSetUp.FindFirst() then
            IanSoftFactory.FnCreateGnlJournalLine(Jtemplate, JBatch, RequestHeader."No.", LineNo, GenJournalLine."Account Type"::"G/L Account",
                                       AllowanceTaxSetUp."AHL Liability", RequestHeader."Posting Date", -RequestHeader."AHL Amount", RequestHeader."Global Dimension 1 Code", RequestHeader."Global Dimension 2 Code",
                                       '', 'AHL ' + FORMAT(RequestHeader.Purpose) + ' for ' + FORMAT(RequestHeader.Purpose), RequestHeader."Pay Mode", RequestHeader."Currency Code", GenJournalLine."Applies-to Doc. Type"::" ", '', RequestHeader."Exchange Rate Factor"
                                       , '');

        RequestLines.RESET;
        RequestLines.SETRANGE("Request No", RequestHeader."No.");
        IF RequestLines.FINDSET THEN BEGIN
            REPEAT
                LineNo := LineNo + 1;
                IanSoftFactory.FnCreateGnlJournalLine(Jtemplate, JBatch, RequestHeader."No.", LineNo, GenJournalLine."Account Type"::"G/L Account",
                                                       RequestLines."Account No", RequestHeader."Posting Date", RequestLines.Amount,
                                                       RequestHeader."Global Dimension 1 Code", RequestHeader."Global Dimension 2 Code",
                                                       '', RequestLines.Description, RequestHeader."Pay Mode", RequestHeader."Currency Code", GenJournalLine."Applies-to Doc. Type"::" ", '', RequestHeader."Exchange Rate Factor"
                                                       , RequestLines."Employee No");
                If RequestLines."AHL Amount" <> 0 then begin
                    LineNo := LineNo + 1;
                    AllowanceTaxSetUp.Reset();
                    AllowanceTaxSetUp.SetFilter("AHL Expense Account", '<>%1', '');
                    if AllowanceTaxSetUp.FindFirst() then
                        IanSoftFactory.FnCreateGnlJournalLineBalanced(Jtemplate, JBatch, RequestHeader."No.", LineNo, GenJournalLine."Account Type"::"G/L Account", AllowanceTaxSetUp."AHL Expense Account"
                                                                     , RequestHeader."Posting Date", 'AHL Employer/Employee', GenJournalLine."Bal. Account Type"::"G/L Account", AllowanceTaxSetUp."AHL Liability", RequestLines."AHL Amount",
                                                                     RequestHeader."Global Dimension 1 Code", RequestHeader."Global Dimension 2 Code", '', GenJournalLine."Applies-to Doc. Type"::" ", '', 1, '');
                end;

                LineNo := LineNo + 1;
                IF AllowanceTaxSetUp.GET(RequestLines."Tax Code") THEN BEGIN
                    AllowanceTaxSetUp.TESTFIELD("Tax Account");
                    TaxAccount := AllowanceTaxSetUp."Tax Account";
                END;
                IanSoftFactory.FnCreateGnlJournalLine(Jtemplate, JBatch, RequestHeader."No.", LineNo, GenJournalLine."Account Type"::"G/L Account",
                                                       TaxAccount, RequestHeader."Posting Date", -RequestLines."Tax Amount",
                                                       RequestHeader."Global Dimension 1 Code", RequestHeader."Global Dimension 2 Code",
                                                       '', RequestLines.Description, RequestHeader."Pay Mode", RequestHeader."Currency Code", GenJournalLine."Applies-to Doc. Type"::" ", '', RequestHeader."Exchange Rate Factor"
                                                       , RequestLines."Employee No");
            UNTIL RequestLines.NEXT = 0;
        END;

        IanSoftFactory.IanPostGeneralJournalLines(Jtemplate, JBatch);

        IanOnAfterPostBoard_Staff(RequestHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Board_Staff Allowance Mgmt", 'IanOnAfterPostBoard_Staff', '', false, false)]
    local procedure IanMarkBoard_StaffAsPosted(var RequestHeader: Record "Request Header")
    var
        GLEntry: Record "G/L Entry";
    begin
        GLEntry.Reset;
        GLEntry.SetRange("Document No.", RequestHeader."No.");
        if GLEntry.FindFirst then begin
            RequestHeader.Posted := true;
            RequestHeader."Posted By" := UserId;
            RequestHeader."Posted On" := Today;
            RequestHeader.Modify(true);
        end;
    end;

    [Scope('Onprem')]
    procedure fnUpdateP9Table(P9EmployeeCode: Code[20]; P9BasicPay: Decimal; P9Allowances: Decimal; P9Benefits: Decimal; P9ValueOfQuarters: Decimal; P9DefinedContribution: Decimal; P9OwnerOccupierInterest: Decimal; P9GrossPay: Decimal; P9TaxablePay: Decimal; P9TaxCharged: Decimal; P9InsuranceRelief: Decimal; P9TaxRelief: Decimal; P9Paye: Decimal; P9NSSF: Decimal; P9SHIF: Decimal; P9Deductions: Decimal; P9NetPay: Decimal; dtCurrPeriod: Date)
    var
        prEmployeeP9Info: Record "Payroll Employee P9 Tax Info";
        intYear: Integer;
        intMonth: Integer;
    begin
        intMonth := Date2DMY(dtCurrPeriod, 2);
        intYear := Date2DMY(dtCurrPeriod, 3);

        prEmployeeP9Info.Reset;
        prEmployeeP9Info.Init;
        prEmployeeP9Info."Employee Code" := P9EmployeeCode;
        prEmployeeP9Info."Basic Pay" := P9BasicPay;
        prEmployeeP9Info.Allowances := P9Allowances;
        prEmployeeP9Info.Benefits := P9Benefits;
        prEmployeeP9Info."Value Of Quarters" := P9ValueOfQuarters;
        prEmployeeP9Info."Defined Contribution" := P9DefinedContribution;
        prEmployeeP9Info."Owner Occupier Interest" := P9OwnerOccupierInterest;
        prEmployeeP9Info."Gross Pay" := P9GrossPay;
        prEmployeeP9Info."Taxable Pay" := P9TaxablePay;
        prEmployeeP9Info."Tax Charged" := P9TaxCharged;
        prEmployeeP9Info."Insurance Relief" := P9InsuranceRelief;
        prEmployeeP9Info."Tax Relief" := P9TaxRelief;
        prEmployeeP9Info.PAYE := P9Paye;
        prEmployeeP9Info.NSSF := P9NSSF;
        prEmployeeP9Info.SHIF := P9SHIF;
        prEmployeeP9Info.Deductions := P9Deductions;
        prEmployeeP9Info."Net Pay" := P9NetPay;
        prEmployeeP9Info."Period Month" := intMonth;
        prEmployeeP9Info."Period Year" := intYear;
        prEmployeeP9Info."Payroll Period" := dtCurrPeriod;
        prEmployeeP9Info.Source := prEmployeeP9Info.Source::"Per Diem";
        prEmployeeP9Info."Entry No" := prEmployeeP9Info.Count + 1;
        prEmployeeP9Info."Line No." := prEmployeeP9Info.Count + 1;
        prEmployeeP9Info.Insert;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Board_Staff Allowance Mgmt", 'IanOnAfterPostBoard_Staff', '', false, false)]
    local procedure IanPopulateP9Table(var RequestHeader: Record "Request Header")
    var
        RequestLines: Record "Request Lines";
        AllowanceCBSBuffer: Record "Allowance CBS Buffer";
        RequestLinesCopy: Record "Request Lines";
        NetAmount: Decimal;
        TaxAmount: Decimal;
        TotalAmount: Decimal;
        TotalRelief: Decimal;
        TaxableAmount: Decimal;
    begin
        RequestLines.RESET;
        RequestLines.SETRANGE("Request No", RequestHeader."No.");
        IF RequestLines.FINDSET THEN BEGIN
            REPEAT
                AllowanceCBSBuffer.INIT;
                AllowanceCBSBuffer."Employee No" := RequestLines."Employee No";
                IF NOT AllowanceCBSBuffer.GET(RequestLines."Employee No") THEN
                    AllowanceCBSBuffer.INSERT;
            UNTIL RequestLines.NEXT = 0;
        END;

        AllowanceCBSBuffer.RESET;
        IF AllowanceCBSBuffer.FINDSET THEN BEGIN
            REPEAT
                RequestLinesCopy.RESET;
                RequestLinesCopy.SETRANGE("Request No", RequestHeader."No.");
                RequestLinesCopy.SETRANGE("Employee No", AllowanceCBSBuffer."Employee No");
                IF RequestLinesCopy.FINDSET THEN BEGIN
                    // RequestLinesCopy.CALCSUMS("Tax Amount", "Net Allowance Amount", "Taxable Amount", "Amount (LCY)", "Tax Relief");
                    TaxableAmount := RequestLinesCopy."Taxable Amount";
                    TaxAmount := RequestLinesCopy."Tax Amount";
                    TotalAmount := RequestLinesCopy."Amount (LCY)";
                    TotalRelief := RequestLinesCopy."Tax Relief";
                    NetAmount := RequestLinesCopy."Net Allowance Amount";


                    fnUpdateP9Table(AllowanceCBSBuffer."Employee No", 0, TotalAmount, 0, 0, 0, 0,
                                TotalAmount, NetAmount,
                                TaxAmount, 0, TotalRelief, TaxAmount, 0, 0, 0,
                                NetAmount, RequestHeader."Payroll Period");
                END;
            UNTIL AllowanceCBSBuffer.NEXT = 0;
        END;

        AllowanceCBSBuffer.DELETEALL;
    end;

    procedure ProcessPayroll(var RequestHeader: Record "Request Header")
    var
        RequestLines: Record "Request Lines";
        RequestLinesCopy: Record "Request Lines";
        NetAmount: Decimal;
        TaxAmount: Decimal;
        TotalAmount: Decimal;
        TotalRelief: Decimal;
        TaxableAmount: Decimal;
        TotalDeductions: Decimal;
        AllowanceAmount: Decimal;
        AllowanceDeductionSetup: Record "Allowance Deduction Setup";
        AllowanceDeductions: Record "Allowance Deduction";
        AllowanceDeductionsb: Record "Allowance Deduction";
        CasualPayrollEntries: Record "Casual Payroll Entries";
    begin
        CasualPayrollEntries.Reset();
        CasualPayrollEntries.SETRANGE("Request No.", RequestHeader."No.");
        if CasualPayrollEntries.FindSet() then
            CasualPayrollEntries.DELETEALL;
        RequestHeader.TestField("Payroll Period");
        RequestLines.RESET;
        RequestLines.SETRANGE("Request No", RequestHeader."No.");
        IF RequestLines.FINDSET THEN BEGIN
            REPEAT
                AllowanceAmount := 0;
                TotalDeductions := 0;
                AllowanceAmount := RequestLines.Amount;
                AllowanceDeductions.Reset();
                AllowanceDeductions.SETRANGE("Request No.", RequestHeader."No.");
                AllowanceDeductions.SETRANGE("Employee No", RequestLines."Employee No");
                AllowanceDeductions.SetRange("PD Transaction Code", RequestLines."PD Transaction Code");
                if AllowanceDeductions.FINDSET then
                    AllowanceDeductions.DELETEALL;

                AllowanceDeductionSetup.RESET;
                AllowanceDeductionSetup.SetCurrentKey("Reduces Tax");
                AllowanceDeductionSetup.SETRANGE("Reduces Tax", true);
                AllowanceDeductionSetup.SETRANGE(Allowance, RequestLines."PD Transaction Code");
                IF AllowanceDeductionSetup.FindSet() THEN BEGIN
                    TotalRelief := 0;
                    repeat
                        AllowanceDeductionsb.Init();
                        AllowanceDeductionsb."Request No." := RequestHeader."No.";
                        AllowanceDeductionsb."Employee No" := RequestLines."Employee No";
                        AllowanceDeductionsb."PD Transaction Code" := RequestLines."PD Transaction Code";
                        AllowanceDeductionsb.Rate := AllowanceDeductionSetup.Rate;
                        AllowanceDeductionsb.Tax := AllowanceDeductionSetup.Tax;
                        AllowanceDeductionsb."Reduces Tax" := AllowanceDeductionSetup."Reduces Tax";
                        AllowanceDeductionsb."Transaction Code" := AllowanceDeductionSetup."Transaction Code";
                        AllowanceDeductionsb."Amount" := GetDeductionAmount(RequestLines.Amount, AllowanceDeductionSetup);
                        AllowanceDeductionsb.Insert(true);
                        TotalDeductions += AllowanceDeductionsb."Amount";
                        TotalRelief += AllowanceDeductionsb."Amount";
                    until AllowanceDeductionSetup.NEXT() = 0;
                END;
                RequestLines."Taxable Amount" := RequestLines.Amount - TotalRelief;
                TaxAmount := 0;
                Commit();
                AllowanceDeductionSetup.RESET;
                AllowanceDeductionSetup.SetCurrentKey(Tax);
                AllowanceDeductionSetup.SETRANGE(Tax, true);
                AllowanceDeductionSetup.SETRANGE(Allowance, RequestLines."PD Transaction Code");
                IF AllowanceDeductionSetup.FindSet() THEN BEGIN
                    repeat
                        AllowanceDeductionsb.Init();
                        AllowanceDeductionsb."Request No." := RequestHeader."No.";
                        AllowanceDeductionsb."Employee No" := RequestLines."Employee No";
                        AllowanceDeductionsb."PD Transaction Code" := RequestLines."PD Transaction Code";
                        AllowanceDeductionsb.Rate := AllowanceDeductionSetup.Rate;
                        AllowanceDeductionsb.Tax := AllowanceDeductionSetup.Tax;
                        AllowanceDeductionsb."Reduces Tax" := AllowanceDeductionSetup."Reduces Tax";
                        AllowanceDeductionsb."Transaction Code" := AllowanceDeductionSetup."Transaction Code";
                        AllowanceDeductionsb."Amount" := GetDeductionAmount(RequestLines."Taxable Amount", AllowanceDeductionSetup);
                        // AllowanceDeductionsb.Amount := AllowanceDeductionsb."Amount" -2400 ;
                        if RequestLines."Taxable Amount" < 24000 then begin
                            AllowanceDeductionsb."Amount" := 0;
                        end;
                        if AllowanceDeductionsb."Amount" < 0 then
                            AllowanceDeductionsb."Amount" := 0;
                        if AllowanceDeductionsb."Amount" > 0 then
                            AllowanceDeductionsb.Insert(true);
                        TotalDeductions += AllowanceDeductionsb."Amount";
                        TaxAmount += AllowanceDeductionsb."Amount";
                        Commit();
                    until AllowanceDeductionSetup.NEXT() = 0;
                END;
                RequestLines."Tax Amount" := TaxAmount;
                RequestLines."Net Allowance Amount" := RequestLines.Amount - TotalDeductions;
                RequestLines.Modify();
            UNTIL RequestLines.NEXT = 0;
        END;
        Commit();
        ConsolidatePayroll(RequestHeader);
    end;

    local Procedure ConsolidatePayroll(var RequestHeader: Record "Request Header")
    var
        RequestLines: Record "Request Lines";
        RequestLinesCopy: Record "Request Lines";
        NetAmount: Decimal;
        TaxAmount: Decimal;
        TotalAmount: Decimal;
        TotalRelief: Decimal;
        TaxableAmount: Decimal;
        GrossPay: Decimal;
        TaxablePay: Decimal;
        TotalDeductions: Decimal;
        PersonalRelief: Decimal;
        CasualPayrollEntries: Record "Casual Payroll Entries";
        CasualPayrollEntriesCopy: Record "Casual Payroll Entries";
        TaxCharged: Decimal;
        PerDiemRates: Record "Per Diem Rates";
        TransactionName: Text[100];
        PAYE: Decimal;
        Emp: Record Employee;
    begin
        //Group Request Lines by Employee No
        RequestLines.RESET;
        RequestLines.SETRANGE("Request No", RequestHeader."No.");
        IF RequestLines.FINDSET() THEN BEGIN
            REPEAT
                NetAmount := 0;
                TaxAmount := 0;
                TotalAmount := 0;
                TotalRelief := 0;
                TaxableAmount := 0;
                TotalDeductions := 0;
                PersonalRelief := 0;
                GrossPay := 0;
                TaxablePay := 0;
                TaxCharged := 0;
                PAYE := 0;

                IF NOT PayrollEntriesExist(RequestHeader."No.", RequestLines."Employee No") then begin
                    RequestLinesCopy.RESET;
                    RequestLinesCopy.SETRANGE("Request No", RequestHeader."No.");
                    RequestLinesCopy.SETRANGE("Employee No", RequestLines."Employee No");
                    IF RequestLinesCopy.FINDSET() THEN BEGIN
                        repeat
                            PerDiemRates.Reset();
                            PerDiemRates.SetRange("Transaction Code", RequestLinesCopy."PD Transaction Code");
                            if PerDiemRates.FindFirst() then
                                TransactionName := PerDiemRates."Transaction Name";
                            UpdateCasualPayrollEntries(RequestHeader."No.", RequestLinesCopy."Employee No", RequestLinesCopy."PD Transaction Code", RequestLinesCopy.Amount, RequestHeader."Payroll Period", 'ALLOWANCE', 1, 1, TransactionName);
                            GrossPay += RequestLinesCopy.Amount;
                            UpdateDeductons(RequestLinesCopy, RequestHeader, TaxCharged, TotalDeductions);
                            TaxableAmount += RequestLinesCopy."Taxable Amount";
                        until RequestLinesCopy.Next() = 0;
                    END;
                    UpdateCasualPayrollEntries(RequestHeader."No.", RequestLines."Employee No", 'GPAY', GrossPay, RequestHeader."Payroll Period", 'GPAY', 1, 5, 'Gross Pay');
                    UpdateCasualPayrollEntries(RequestHeader."No.", RequestLines."Employee No", 'TXBP', TaxableAmount, RequestHeader."Payroll Period", 'TAX CALCULATION', 2, 1, 'Taxable Pay');
                    UpdateCasualPayrollEntries(RequestHeader."No.", RequestLines."Employee No", 'TXCH', TaxCharged, RequestHeader."Payroll Period", 'TAX CALCULATION', 2, 2, 'Tax Charged');
                    Emp.Get(RequestLines."Employee No");
                    if Emp."Type of Employee" <> Emp."Type of Employee"::Board then
                        PersonalRelief := 2400
                    else
                        PersonalRelief := 0;

                    UpdateCasualPayrollEntries(RequestHeader."No.", RequestLines."Employee No", 'PR', PersonalRelief, RequestHeader."Payroll Period", 'TAX CALCULATION', 2, 3, 'Personal Relief');
                    PAYE := TaxCharged - PersonalRelief;
                    UpdateCasualPayrollEntries(RequestHeader."No.", RequestLines."Employee No", 'PAYE', PAYE, RequestHeader."Payroll Period", 'DEDUCTION', 3, 4, 'PAYE');
                    TotalDeductions += PAYE;
                    NetAmount := GrossPay - TotalDeductions;
                    NetAmount := Round(NetAmount, 1, '>'); // Ensure rounding to 2 decimal places
                    UpdateCasualPayrollEntries(RequestHeader."No.", RequestLines."Employee No", 'TOT-DED', TotalDeductions, RequestHeader."Payroll Period", 'TOT-DED', 3, 5, 'Total Deductions');
                    UpdateCasualPayrollEntries(RequestHeader."No.", RequestLines."Employee No", 'NPAY', NetAmount, RequestHeader."Payroll Period", 'NPAY', 4, 5, 'Net Pay');
                end;
            UNTIL RequestLines.NEXT = 0;
        END;
    end;

    local Procedure UpdateDeductons(RequestLine: Record "Request Lines"; RequestHeader: Record "Request Header"; var TaxCharged: Decimal; var TotalDeductions: Decimal)
    var
        AllowanceDeduction: Record "Allowance Deduction";
        AllowanceDeductionB: Record "Allowance Deduction";
        AllowanceDeductionSetup: Record "Allowance Tax Set Up";
        TransactionName: Text[100];
    begin
        AllowanceDeduction.Reset();
        AllowanceDeduction.SETRANGE("Request No.", RequestHeader."No.");
        AllowanceDeduction.SETRANGE("Employee No", RequestLine."Employee No");
        AllowanceDeduction.SETRANGE("PD Transaction Code", RequestLine."PD Transaction Code");
        if AllowanceDeduction.FindSet() then begin
            repeat
                if AllowanceDeduction.Tax then
                    TaxCharged += AllowanceDeduction.Amount
                else begin
                    AllowanceDeductionSetup.Reset();
                    AllowanceDeductionSetup.SetRange("Tax Code", AllowanceDeduction."Transaction Code");
                    if AllowanceDeductionSetup.FindFirst() then
                        TransactionName := AllowanceDeductionSetup.Description
                    else
                        TransactionName := AllowanceDeduction."Transaction Code";
                    UpdateCasualPayrollEntries(RequestHeader."No.", RequestLine."Employee No", AllowanceDeduction."Transaction Code", AllowanceDeduction.Amount, RequestHeader."Payroll Period", 'DEDUCTION', 3, 1, TransactionName);
                    TotalDeductions += AllowanceDeduction.Amount;
                end;
            until AllowanceDeduction.Next() = 0;
        end;
    end;

    local Procedure PayrollEntriesExist(RequestNo: Code[20]; EmployeeNo: Code[20]): Boolean
    var
        CasualPayrollEntries: Record "Casual Payroll Entries";
    begin
        CasualPayrollEntries.RESET;
        CasualPayrollEntries.SETRANGE("Request No.", RequestNo);
        CasualPayrollEntries.SETRANGE("Employee No.", EmployeeNo);
        if CasualPayrollEntries.FindFirst() then
            exit(true);
        exit(false);
    end;

    local Procedure UpdateCasualPayrollEntries(RequestNo: Code[20]; EmployeeNo: Code[20]; TransactionCode: Code[20]; TransAmount: Decimal; PayrollPeriod: Date; GroupText: Text[30]; GroupOrder: Integer; SubGroupOrder: Integer; TransactionName: Text[100])
    var
        CasualPayrollEntries: Record "Casual Payroll Entries";
        CasualPayrollEntriesCopy: Record "Casual Payroll Entries";
    begin
        if TransAmount = 0 then
            exit;
        CasualPayrollEntries.RESET;
        CasualPayrollEntries.SETRANGE("Request No.", RequestNo);
        CasualPayrollEntries.SETRANGE("Employee No.", EmployeeNo);
        CasualPayrollEntries.SETRANGE("Transaction Code", TransactionCode);
        if CasualPayrollEntries.FindFirst() then begin
            CasualPayrollEntries."Payroll Period" := PayrollPeriod;
            CasualPayrollEntries."Group Text" := GroupText;
            CasualPayrollEntries."Group Order" := GroupOrder;
            CasualPayrollEntries."Sub Group Order" := SubGroupOrder;
            CasualPayrollEntries."Amount" += TransAmount;
            CasualPayrollEntries."Transaction Name" := TransactionName;
            CasualPayrollEntries.Validate("Employee No.", EmployeeNo);
            CasualPayrollEntries.Modify(true);
        end else begin
            CasualPayrollEntries.INIT;
            CasualPayrollEntries."Request No." := RequestNo;
            CasualPayrollEntries.Validate("Employee No.", EmployeeNo);
            CasualPayrollEntries."Transaction Code" := TransactionCode;
            CasualPayrollEntries."Payroll Period" := PayrollPeriod;
            CasualPayrollEntries."Group Text" := GroupText;
            CasualPayrollEntries."Group Order" := GroupOrder;
            CasualPayrollEntries."Sub Group Order" := SubGroupOrder;
            CasualPayrollEntries."Amount" := TransAmount;
            CasualPayrollEntries."Transaction Name" := TransactionName;
            CasualPayrollEntries.INSERT(true);
        end;
    end;

    local Procedure GetDeductionAmount(BaseAmount: Decimal; AllowanceDeductionSetup: Record "Allowance Deduction Setup"): Decimal
    var
        PayrollProcessing: Codeunit "Payroll Processing";
    begin
        case AllowanceDeductionSetup."Calculation Method" of
            AllowanceDeductionSetup."Calculation Method"::"Flat Amount":
                exit(AllowanceDeductionSetup.Rate);
            AllowanceDeductionSetup."Calculation Method"::Percentage:
                exit(BaseAmount * (AllowanceDeductionSetup.Rate / 100));
            AllowanceDeductionSetup."Calculation Method"::"Bracket Table":
                begin
                    exit(PayrollProcessing.GetBracketTable(AllowanceDeductionSetup."Bracket Table", BaseAmount));
                end;
        end;
        exit(0);
    end;

}

