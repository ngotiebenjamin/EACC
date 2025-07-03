report 52203487 "Generate P10 File"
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
                    ApplicationArea = all;
                    TableRelation = "Payroll Periods"."Start Date";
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
    var
        Window: Dialog;
        GenerateP10: Codeunit "Generate P10";
    begin

        if PayrollPeriod = 0D then
            Error('Payroll Period Must Have a Value');
           // GenerateP10.CreateP10(PayrollPeriod);
           GenerateP10.CreateSimplifiedP10(PayrollPeriod);
        /*CreateExcellFile.GenerateP10Header();
        Employee.Reset();
        Employee.SetRange(Status, Employee.Status::Active);
        if Employee.FindSet then begin
            Window.Open('Generating \#1###');
            repeat
                RowNo := RowNo + 1;
                Window.Update(1, Employee."First Name");
                BasicPay := IanGetBasicPay(Employee."No.", PayrollPeriod);
                Allowances := IanGetAllowances(Employee."No.", PayrollPeriod);
                TotalPension := IanGetTotalPension(Employee."No.", PayrollPeriod);
                Relief := IanGetTotalRelief(Employee."No.", PayrollPeriod);
                TaxablePay := IanGetTotalTaxablePay(Employee."No.", PayrollPeriod);
                TaxCharged := IanGetTotalTaxCharged(Employee."No.", PayrollPeriod);
                PAYEE := IanGetTotalPAYE(Employee."No.", PayrollPeriod);
                HouseAllowance := IanGetHouseAllowances(Employee."No.", PayrollPeriod);
                "Transport Allowance" := IanGetTransportAllowances(Employee."No.", PayrollPeriod);
                OverTimeAllowance := IanGetOverTimeAllowances(Employee."No.", PayrollPeriod);
                DirectorsFeeAllowance := IanGetDirectorsAllowances(Employee."No.", PayrollPeriod);
                LeaveAllowance := IanGetLeaveAllowances(Employee."No.", PayrollPeriod);
                CreateExcellFile.FnCreateExcelLines(Employee."KRA Number", IanGetEmpName(Employee."No."), 'Resident',
                                                    IanGetEmployeeType(Employee."No."), Format(BasicPay),
                                                    Format(HouseAllowance), Format("Transport Allowance"), Format(LeaveAllowance), Format(OverTimeAllowance)
                                                    , Format(DirectorsFeeAllowance), '0',
                                                    Format(Allowances), '0', '0', '0',
                                                    '0', '0', 'Benefit not given', '0', '0', '0', '0', '0', '0', Format(TotalPension), '0',
                                                    '0', '0', '0', Format(TaxablePay), Format(TaxCharged)
                                                    , Format(Relief), '0', Format(PAYEE), Format(PAYEE), RowNo);

            until Employee.Next = 0;
            Window.Close();
        end;
        CreateExcellFile.CreateExcelSheet('P10 File', true);
        CreateExcellFile.FnOpenExcelFile('P10 For ' + Format(PayrollPeriod), ' ');*/
    end;

    var
        PayPeriodTrans: Record "Payroll Period Transaction";
        PayrollPeriod: Date;
        CreateExcellFile: Codeunit "Create P10 Excell File";
        RowNo: Integer;
        TotalAmount: Decimal;
        Employee: Record Employee;
        RwoNo: Integer;
        BasicPay: Decimal;
        TaxablePay: Decimal;
        TaxCharged: Decimal;
        PAYEE: Decimal;
        Relief: Decimal;
        Allowances: Decimal;
        TotalPension: Decimal;
        HouseAllowance: Decimal;
        "Transport Allowance": Decimal;
        OverTimeAllowance: Decimal;
        DirectorsFeeAllowance: Decimal;
        LeaveAllowance: Decimal;
    trigger OnInitReport()
    var
        PayrollPeriods: Record "Payroll Periods";
     begin
        PayrollPeriods.Reset();
        PayrollPeriods.SetCurrentKey("Start Date");
        PayrollPeriods.SetRange(Closed, false);
        if PayrollPeriods.FindFirst() then 
            PayrollPeriod := PayrollPeriods."Start Date";
    end;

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

