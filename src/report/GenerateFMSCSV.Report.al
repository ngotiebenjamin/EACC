report 52203486 "Generate FMS CSV"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    ProcessingOnly = true;

    dataset
    {
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Payroll Period"; PayrollPeriod)
                {
                    TableRelation = "Payroll Periods"."Start Date";
                }
                field("Posting Date"; PostingDate)
                {
                }
                field(DataType; DataType)
                {
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPostReport()
    begin

        if PayrollPeriod = 0D then
            Error('Payroll Period Must Have a Value');

        if PostingDate = 0D then
            Error('Posting Date Must Have a Value');

        CreateExcellFile.FnMakeExcelHeaderFMS();
        RowNo := 1;

        PayrollPeriods.Reset();
        PayrollPeriods.SetRange("Start Date", PayrollPeriod);
        PayrollPeriods.findfirst();

        RowNo := 1;
        PayPeriodTrans.Reset();
        if DataType in [DataType::GPAY] then
            PayPeriodTrans.SetRange("Transaction Code", 'GPAY');
        if DataType in [DataType::GRATUITY] then
            PayPeriodTrans.SetFilter("Transaction Code", '%1|%2', 'GRAT01', 'GRAT02');
        if DataType in [DataType::MEDICAL] then
            PayPeriodTrans.SetRange("Transaction Code", 'MEDAL01');
        if DataType in [DataType::NITA] then
            PayPeriodTrans.SetRange("Transaction Code", 'NITA');
        if DataType in [DataType::NSSF] then
            PayPeriodTrans.SetFilter("Transaction Code", '%1|%2', 'NSSF', 'NSSFVC0');
        if PayPeriodTrans.FindSet then begin
            repeat
                RowNo := RowNo + 1;
                Employee.Get(PayPeriodTrans."Employee Code");
                EmployeeDonors.Reset();
                EmployeeDonors.SetRange("Employee No", PayPeriodTrans."Employee Code");
                EmployeeDonors.SetRange("Grant Status", EmployeeDonors."Grant Status"::Active);
                if EmployeeDonors.FindFirst() then begin
                    repeat
                        EmployeeDonors.TestField(Percentage);
                        CreateExcellFile.FnMakeExcelLinesFMS(Format(PostingDate), '', ('PR-' + Format(PayrollPeriod)),
                                                              Format(GenJournalLine."Account Type"::"G/L Account"),
                                                              AccountNo, EmployeeDonors."Donor Code", '', EmployeeDonors."Grant Activity", '',
                                                              Employee."Global Dimension 4 Code", '', PayPeriodTrans."Employee Code",
                                                              '', '', '', PayrollPeriods."Period Name", 'Payroll transaction for ' + Format(PayrollPeriod),
                                                              '', '', Format(GenJournalLine."Account Type"::"G/L Account"),
                                                              BalancingAccNo, '', '', Format(PayPeriodTrans.Amount * (EmployeeDonors.Percentage / 100)), Format(1),
                                                              RowNo);
                    until EmployeeDonors.Next = 0;
                end;
            until PayPeriodTrans.Next = 0;
        end;
        CreateExcellFile.FnOpenExcelFile('Payroll transactions ' + Format(PayrollPeriod), ' ');
    end;

    var
        PayPeriodTrans: Record "Payroll Period Transaction";
        PayrollPeriod: Date;
        CreateExcellFile: Codeunit "Create P10 Excell File";
        RowNo: Integer;
        TotalAmount: Decimal;
        Employee: Record Employee;
        RwoNo: Integer;
        PostingDate: Date;
        GenJournalLine: Record "Gen. Journal Line";
        AccountNo: Code[20];
        FundCode: Code[50];
        EmployeeDonors: Record "Employee Donors";
        PayrollPeriods: Record "Payroll Periods";
        BalancingAccNo: Code[20];
        DataType: Option " ",GPAY,GRATUITY,MEDICAL,NITA,NSSF;

    local procedure IanGetEmpName(EmpCode: Code[20]): Text
    var
        EmployeesHR: Record Employee;
    begin
        if EmployeesHR.Get(EmpCode) then
            exit(EmployeesHR."First Name" + ' ' + EmployeesHR."Middle Name" + ' ' + EmployeesHR."Last Name");
    end;

    local procedure IanGetEmpPIN(EmpCode: Code[20]): Text
    var
        Employee: Record Employee;
    begin
        if Employee.Get(EmpCode) then begin
            exit(Employee."KRA Number");
        end;
    end;

    local procedure IanGetEmployeeType(EmpCode: Code[20]): Text
    var
        Employee: Record Employee;
    begin
        if Employee.Get(EmpCode) then begin
            if Employee."Nature Of Employment" in [Employee."Nature Of Employment"::Secondary] then
                exit('Secondary Employee')
            else
                exit('Primary Employee');
        end;
    end;

    local procedure IanGetAllowances(EmpCode: Code[20]; PeriodCode: Date): Decimal
    var
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        Amount: Decimal;
    begin
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Employee Code", EmpCode);
        PayrollPeriodTransaction.SetRange("Payroll Period", PeriodCode);
        PayrollPeriodTransaction.SetRange("Group Text", 'ALLOWANCES');
        if PayrollPeriodTransaction.FindSet then begin
            repeat
                if PayrollTransactionCode.Get(PayrollPeriodTransaction."Transaction Code") then begin
                    Amount += PayrollPeriodTransaction.Amount;
                end;
            until PayrollPeriodTransaction.Next = 0;
        end;

        exit(Amount);

    end;

    local procedure IanGetBasicPay(EmpCode: Code[20]; PeriodCode: Date): Decimal
    var
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        Amount: Decimal;
    begin
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Employee Code", EmpCode);
        PayrollPeriodTransaction.SetRange("Payroll Period", PeriodCode);
        PayrollPeriodTransaction.SetRange("Transaction Code", 'BPAY');
        if PayrollPeriodTransaction.FindSet then begin
            Amount := PayrollPeriodTransaction.Amount;
        end;

        exit(Amount);

    end;

    local procedure IanGetTotalPension(EmpCode: Code[20]; PeriodCode: Date): Decimal
    var
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        Amount: Decimal;
    begin
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Employee Code", EmpCode);
        PayrollPeriodTransaction.SetRange("Payroll Period", PeriodCode);
        PayrollPeriodTransaction.SetFilter("Transaction Code", '=%1|=%2', 'NSSF', '7');
        if PayrollPeriodTransaction.FindSet then begin
            Amount := PayrollPeriodTransaction.Amount;
        end;

        exit(Amount);

    end;

    local procedure IanGetTotalRelief(EmpCode: Code[20]; PeriodCode: Date): Decimal
    var
        Amount: Decimal;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
    begin
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Employee Code", EmpCode);
        PayrollPeriodTransaction.SetRange("Payroll Period", PeriodCode);
        PayrollPeriodTransaction.SetRange("Transaction Code", 'PSNR');
        if PayrollPeriodTransaction.FindSet then begin
            Amount := PayrollPeriodTransaction.Amount;
        end;

        exit(Amount);

    end;

    local procedure IanGetTotalPAYE(EmpCode: Code[20]; PeriodCode: Date): Decimal
    var
        Amount: Decimal;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
    begin
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Employee Code", EmpCode);
        PayrollPeriodTransaction.SetRange("Payroll Period", PeriodCode);
        PayrollPeriodTransaction.SetRange("Transaction Code", 'PAYE');
        if PayrollPeriodTransaction.FindSet then begin
            Amount := PayrollPeriodTransaction.Amount;
        end;

        exit(Amount);

    end;

    local procedure IanGetTotalTaxablePay(EmpCode: Code[20]; PeriodCode: Date): Decimal
    var
        Amount: Decimal;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
    begin
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Employee Code", EmpCode);
        PayrollPeriodTransaction.SetRange("Payroll Period", PeriodCode);
        PayrollPeriodTransaction.SetRange("Transaction Code", 'TXBP');
        if PayrollPeriodTransaction.FindSet then begin
            Amount := PayrollPeriodTransaction.Amount;
        end;

        exit(Amount);

    end;

    local procedure IanGetTotalTaxCharged(EmpCode: Code[20]; PeriodCode: Date): Decimal
    var
        Amount: Decimal;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
    begin
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Employee Code", EmpCode);
        PayrollPeriodTransaction.SetRange("Payroll Period", PeriodCode);
        PayrollPeriodTransaction.SetRange("Transaction Code", 'TXCHRG');
        if PayrollPeriodTransaction.FindSet then begin
            Amount := PayrollPeriodTransaction.Amount;
        end;

        exit(Amount);

    end;

    local procedure IanGetHouseAllowances(EmpCode: Code[20]; PeriodCode: Date): Decimal
    var
        Amount: Decimal;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
    begin
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Employee Code", EmpCode);
        PayrollPeriodTransaction.SetRange("Payroll Period", PeriodCode);
        PayrollPeriodTransaction.SetRange("Group Text", 'ALLOWANCE');
        if PayrollPeriodTransaction.FindSet then begin
            repeat
                if (PayrollTransactionCode.Get(PayrollPeriodTransaction."Transaction Code"))
                      and
                        (PayrollTransactionCode."P10 Allowance Type" = PayrollTransactionCode."P10 Allowance Type"::House) then begin
                    Amount += PayrollPeriodTransaction.Amount;
                end;
            until PayrollPeriodTransaction.Next = 0;
        end;

        exit(Amount);

    end;

    local procedure IanGetTransportAllowances(EmpCode: Code[20]; PeriodCode: Date): Decimal
    var
        Amount: Decimal;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
    begin
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Employee Code", EmpCode);
        PayrollPeriodTransaction.SetRange("Payroll Period", PeriodCode);
        PayrollPeriodTransaction.SetRange("Group Text", 'ALLOWANCE');
        if PayrollPeriodTransaction.FindSet then begin
            repeat
                if (PayrollTransactionCode.Get(PayrollPeriodTransaction."Transaction Code"))
                      and
                        (PayrollTransactionCode."P10 Allowance Type" = PayrollTransactionCode."P10 Allowance Type"::Transport) then begin
                    Amount += PayrollPeriodTransaction.Amount;
                end;
            until PayrollPeriodTransaction.Next = 0;
        end;

        exit(Amount);

    end;

    local procedure IanGetLeaveAllowances(EmpCode: Code[20]; PeriodCode: Date): Decimal
    var
        Amount: Decimal;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
    begin
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Employee Code", EmpCode);
        PayrollPeriodTransaction.SetRange("Payroll Period", PeriodCode);
        PayrollPeriodTransaction.SetRange("Group Text", 'ALLOWANCE');
        if PayrollPeriodTransaction.FindSet then begin
            repeat
                if (PayrollTransactionCode.Get(PayrollPeriodTransaction."Transaction Code"))
                      and
                        (PayrollTransactionCode."P10 Allowance Type" = PayrollTransactionCode."P10 Allowance Type"::Leave) then begin
                    Amount += PayrollPeriodTransaction.Amount;
                end;
            until PayrollPeriodTransaction.Next = 0;
        end;

        exit(Amount);

    end;

    local procedure IanGetOverTimeAllowances(EmpCode: Code[20]; PeriodCode: Date): Decimal
    var
        Amount: Decimal;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
    begin
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Employee Code", EmpCode);
        PayrollPeriodTransaction.SetRange("Payroll Period", PeriodCode);
        PayrollPeriodTransaction.SetRange("Group Text", 'ALLOWANCE');
        if PayrollPeriodTransaction.FindSet then begin
            repeat
                if (PayrollTransactionCode.Get(PayrollPeriodTransaction."Transaction Code"))
                      and
                        (PayrollTransactionCode."P10 Allowance Type" = PayrollTransactionCode."P10 Allowance Type"::"Over Time") then begin
                    Amount += PayrollPeriodTransaction.Amount;
                end;
            until PayrollPeriodTransaction.Next = 0;
        end;

        exit(Amount);

    end;

    local procedure IanGetDirectorsAllowances(EmpCode: Code[20]; PeriodCode: Date): Decimal
    var
        Amount: Decimal;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
    begin
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Employee Code", EmpCode);
        PayrollPeriodTransaction.SetRange("Payroll Period", PeriodCode);
        PayrollPeriodTransaction.SetRange("Group Text", 'ALLOWANCE');
        if PayrollPeriodTransaction.FindSet then begin
            repeat
                if (PayrollTransactionCode.Get(PayrollPeriodTransaction."Transaction Code"))
                      and
                        (PayrollTransactionCode."P10 Allowance Type" = PayrollTransactionCode."P10 Allowance Type"::"Directors Fee") then begin
                    Amount += PayrollPeriodTransaction.Amount;
                end;
            until PayrollPeriodTransaction.Next = 0;
        end;

        exit(Amount);

    end;
}

