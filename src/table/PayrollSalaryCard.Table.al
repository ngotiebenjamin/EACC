table 52203663 "Payroll Salary Card"
{

    fields
    {
        field(1; "Employee Code"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";
        }
        field(2; "Basic Pay"; Decimal)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
            end;
        }
        field(3; "Payment Mode"; Option)
        {
            DataClassification = CustomerContent;
            Description = 'Bank Transfer,Cheque,Cash,FOSA';
            OptionMembers = "Bank Transfer",Cheque,Cash,FOSA;
        }
        field(4; Currency; Code[10])
        {
            DataClassification = CustomerContent;
            TableRelation = Currency.Code;
        }
        field(5; "Pays NSSF"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Pays SHIF"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Pays PAYE"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(8; "Payslip Message"; Text[100])
        {
            DataClassification = CustomerContent;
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
            DataClassification = CustomerContent;
        }
        field(15; "Suspension Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(16; "Suspension Reasons"; Text[200])
        {
            DataClassification = CustomerContent;
        }
        field(17; "Stop Relief"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(18; "Period Filter"; Date)
        {
            FieldClass = FlowFilter;
            TableRelation = "Payroll Periods"."Start Date";
        }
        field(19; "Insurance Certificate?"; Boolean)
        {
            DataClassification = CustomerContent;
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

