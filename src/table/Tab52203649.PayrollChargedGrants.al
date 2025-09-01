table 52203649 "Payroll Charged Grants"
{

    fields
    {
        field(1; "Emp Code"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";
        }
        field(2; "Payroll Period"; Date)
        {
            DataClassification = CustomerContent;
            TableRelation = "Payroll Periods"."Start Date";
        }
        field(3; "Period Month"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Period Year"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(5; "Grant Code"; Code[100])
        {
            DataClassification = CustomerContent;
        }
        field(6; Percentage; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Payroll Type"; Code[50])
        {
            CalcFormula = Lookup(Employee."Global Dimension 6 Code" WHERE("No." = FIELD("Emp Code")));
            FieldClass = FlowField;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(6),
                                                          "Dimension Value Type" = CONST(Standard),
                                                          Blocked = CONST(false));
        }
    }

    keys
    {
        key(Key1; "Emp Code", "Payroll Period", "Grant Code")
        {
        }
    }

    fieldgroups
    {
    }
}

