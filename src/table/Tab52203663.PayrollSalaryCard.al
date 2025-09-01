table 52203663 "Payroll Salary Card"
{

    fields
    {
        field(1; "Employee Code"; Code[20])
        {
            
            TableRelation = Employee."No.";
            Caption = 'Employee No.';
        }
        field(2; "Basic Pay"; Decimal)
        {
            

            trigger OnValidate()
            begin
            end;
        }
        field(3; "Payment Mode"; Option)
        {
            
            Description = 'Bank Transfer,Cheque,Cash,FOSA';
            OptionMembers = "Bank Transfer",Cheque,Cash,FOSA;
        }
        field(4; Currency; Code[10])
        {
            
            TableRelation = Currency.Code;
        }
        field(5; "Pays NSSF"; Boolean)
        {
            
        }
        field(6; "Pays SHIF"; Boolean)
        {
            
        }
        field(7; "Pays PAYE"; Boolean)
        {
            
        }
        field(8; "Payslip Message"; Text[100])
        {
            
        }
        field(9; "Cumm BasicPay"; Decimal)
        {
            CalcFormula = Sum("Payroll Employee P9 Tax Info"."Basic Pay" WHERE("Employee Code" = FIELD("Employee Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Cumm GrossPay"; Decimal)
        {
            CalcFormula = Sum("Payroll Employee P9 Tax Info"."Gross Pay" WHERE("Employee Code" = FIELD("Employee Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Cumm NetPay"; Decimal)
        {
            CalcFormula = Sum("Payroll Employee P9 Tax Info"."Net Pay" WHERE("Employee Code" = FIELD("Employee Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Cumm Allowances"; Decimal)
        {
            CalcFormula = Sum("Payroll Period Transaction".Amount WHERE("Employee Code" = FIELD("Employee Code"),
                                                                         "Group Order" = CONST(3)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Cumm Deductions"; Decimal)
        {
            CalcFormula = Sum("Payroll Period Transaction".Amount WHERE("Employee Code" = FIELD("Employee Code"),
                                                                         "Group Order" = CONST(8),
                                                                         "Sub Group Order" = FILTER(1 | 8),
                                                                         "Transaction Code" = FILTER(<> 'Total deduction')));
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "Suspend Pay"; Boolean)
        {
            
        }
        field(15; "Suspension Date"; Date)
        {
            
        }
        field(16; "Suspension Reasons"; Text[200])
        {
            
        }
        field(17; "Stop Relief"; Boolean)
        {
            
        }
        field(18; "Period Filter"; Date)
        {
            FieldClass = FlowFilter;
            TableRelation = "Payroll Periods"."Start Date";
        }
        field(19; "Insurance Certificate?"; Boolean)
        {
            
        }
        field(20;"Attachment Basic Pay";Decimal)
        {
            
        }
    }

    keys
    {
        key(Key1; "Employee Code")
        {
        }
    }

    fieldgroups
    {
    }
}

