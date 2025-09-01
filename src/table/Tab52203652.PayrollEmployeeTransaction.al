table 52203652 "Payroll Employee Transaction"
{

    fields
    {
        field(1; "Employee Code"; Code[30])
        {
            TableRelation = Employee."No.";
        }
        field(2; "Transaction Code"; Code[30])
        {
            TableRelation = "Payroll Transaction Code"."Transaction Code" where(Blocked = const(false));

            trigger OnValidate()
            var
                PRTransactionCodes: Record "Payroll Transaction Code";
                SelectedPeriod: Date;
                objPeriod: Record "Payroll Periods";
                PeriodName: Text[30];
                PeriodTrans: Record "Payroll Period Transaction";
                PeriodMonth: Integer;
                PeriodYear: Integer;
                blnIsLoan: Boolean;
                transType: Text[30];
                strExtractedFrml: Text[30];
                curTransAmount: Decimal;
                empCode: Text[30];
                PREmployeeTrans: Record "Payroll Employee Transaction";
                i: Integer;
                HREmp: Record Employee;
                objOCX: Codeunit "Payroll Processing";
            begin
                blnIsLoan := false;

                PRTransactionCodes.Reset();
                PRTransactionCodes.SetRange(PRTransactionCodes."Transaction Code", "Transaction Code");
                if PRTransactionCodes.Find('-') then begin
                        "Transaction Name" := PRTransactionCodes."Transaction Name";
                "Sacco loan" := PRTransactionCodes."IsCoop/LnRep";
                "Exempt from Interest" := PRTransactionCodes."Exempt Interest";
                end;
                

                objPeriod.Reset();
                objPeriod.SetRange(Closed, false);
                if objPeriod.Find('-') then begin
                    SelectedPeriod := objPeriod."Start Date";

                    "Payroll Period" := SelectedPeriod;
                    "Period Month" := objPeriod."Period Month";
                    "Period Year" := objPeriod."Period Year";
                end;
                IF PRTransactionCodes."Special Transactions" = 8 THEN blnIsLoan := TRUE;

                IF PRTransactionCodes."Is Formula" = TRUE OR PRTransactionCodes."Is Pension" = FALSE THEN BEGIN
                    empCode := "Employee Code";
                    CLEAR(objOCX);
                    curTransAmount := objOCX.fnDisplayFrmlValues(empCode, PeriodMonth, PeriodYear, PRTransactionCodes.Formula);
                    Amount := curTransAmount;
                END;

                curTransAmount := 0;

                IF PRTransactionCodes."Include Employer Deduction" = TRUE THEN BEGIN
                    curTransAmount := objOCX.fnDisplayFrmlValues(empCode, PeriodMonth, PeriodYear, PRTransactionCodes."Is Formula for employer");
                    "Employer Amount" := curTransAmount;
                END;
            end;
        }
        field(3; "Transaction Name"; Text[100])
        {
        }
        field(4; Amount; Decimal)
        {
            trigger OnValidate()
            var
                PayrollTransactionCode: Record "Payroll Transaction Code";
                PayrollProcessing: Codeunit "Payroll Processing";
            begin
                if PayrollTransactionCode.Get("Transaction Code") then
                    if PayrollTransactionCode."Transaction Type" = PayrollTransactionCode."Transaction Type"::Deduction then
                        PayrollProcessing.MockPayroll("Employee Code", "Payroll Period");
            end;
        }
        field(5; Balance; Decimal)
        {
            DecimalPlaces = 2;
            trigger OnValidate()
            begin
                "Original Amount" := Balance;
            end;
        }
        field(6; "Original Amount"; Decimal)
        {
        }
        field(7; "Period Month"; Integer)
        {
        }
        field(8; "Period Year"; Integer)
        {
        }
        field(9; "Payroll Period"; Date)
        {
            TableRelation = "Payroll Periods"."Start Date";
            trigger OnValidate()
            begin
                Rec."Period Month" := Date2DMY("Payroll Period", 2);
                Rec."Period Year" := Date2DMY("Payroll Period", 3);
            end;
        }
        field(10; "#of Repayments"; Integer)
        {

            trigger OnValidate()
            begin
                if (Balance > 0) and ("#of Repayments" > 0) then
                    Amount := Balance / "#of Repayments"
            end;
        }
        field(11; Membership; Code[10])
        {
        }
        field(12; "Reference No"; Text[100])
        {
        }
        field(13; integera; Integer)
        {
        }
        field(14; "Employer Amount"; Decimal)
        {
        }
        field(15; "Employer Balance"; Decimal)
        {
        }
        field(16; "Stop for Next Period"; Boolean)
        {
        }
        field(17; "Amortized Loan Total Repay Amt"; Decimal)
        {
        }
        field(18; "Start Date"; Date)
        {
        }
        field(19; "End Date"; Date)
        {
        }
        field(20; "Loan Number"; Code[100])
        {
        }
        field(21; "Payroll Code"; Code[20])
        {
        }
        field(22; "No of Units"; Decimal)
        {
        }
        field(23; Suspended; Boolean)
        {
        }
        field(24; "Entry No"; Integer)
        {
            AutoIncrement = false;
        }
        field(38; "IsCoop/LnRep"; Boolean)
        {
            CalcFormula = Lookup("Payroll Transaction Code"."IsCoop/LnRep" WHERE("Transaction Code" = FIELD("Transaction Code")));
            FieldClass = FlowField;
        }
        field(39; EmployeePostingG; Code[20])
        {
            CalcFormula = Lookup(Employee."Employee Posting Group" WHERE("No." = FIELD("Employee Code")));
            FieldClass = FlowField;
        }
        field(40; grants; Code[20])
        {
        }
        field(41; Stopped; Boolean)
        {
        }
        field(42; "Subledger Account"; Code[10])
        {
            TableRelation = IF ("Subledger Account" = CONST('VENDOR')) Vendor."No." WHERE(Blocked = FILTER(<> All),
                                                                                         "Vendor Posting Group" = CONST('OTHERS'))
            ELSE
            IF ("Subledger Account" = CONST('CUSTOMER')) Customer."No." WHERE(Blocked = FILTER(<> All));
        }
        field(43; Subledger; Option)
        {
            OptionCaption = ' ,Customer,Vendor';
            OptionMembers = " ",Customer,Vendor;
        }
        field(44; "Sacco loan"; Boolean)
        {
        }
        field(45; "Sacco share"; Boolean)
        {
        }
        field(47; "Loan Interest Rate"; Decimal)
        {
        }
        field(48; "Exempt from Interest"; Boolean)
        {
        }
        field(49; Grade; Code[20])
        {
            FieldClass = Normal;
            TableRelation = "Employee Payroll Scales".Scale;
        }
        field(50; Installment; Integer)
        {
        }
        field(51; InputIntAmount; Boolean)
        {
        }
        field(52; "Interest Amount"; Decimal)
        {
        }
        field(53; "Exempt Pension"; Boolean)
        {
        }
        field(54; "Temporary Transaction"; Boolean)
        {
            
        }
        field(55; "Imprest No"; Code[50])
        {
            
            TableRelation = "Request Header"."No." WHERE("Employee No." = FIELD("Employee Code"),
                                                          Posted = CONST(true),
                                                          Surrendered = CONST(false),
                                                          "To Recover From Payroll" = CONST(true));
        }
        field(57; Step; Code[20])
        {
            
            TableRelation = "Salary Scale Pointers".Step WHERE(Scale = FIELD(Grade));
        }
        field(58; "No Of Periods"; Integer)
        {
            
        }
        field(59; "Executed periods"; Integer)
        {
            
            Editable = false;
        }
        field(60;"Employee Name";Text[150])
        {
            FieldClass =FlowField;
            CalcFormula = lookup(Employee."Full Name" where("No."=field("Employee Code")));
              
        }
    }

    keys
    {
        key(Key1; "Employee Code", "Transaction Code", "Payroll Period", "Period Month", "Period Year")
        {
        }
    }

    fieldgroups
    {
    }

    var
        PayrollTransactionCode: Record "Payroll Transaction Code";
        PayrollPeriods: Record "Payroll Periods";
        Employee: Record Employee;
}

