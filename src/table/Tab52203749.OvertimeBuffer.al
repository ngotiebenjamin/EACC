table 52203749 "Overtime Buffer"
{
    Caption = 'Overtime Buffer';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
        }
        field(2; "Employee Name"; Text[100])
        {
            Caption = 'Employee Name';
        }
        field(3; "Overtime Hours"; Decimal)
        {
            Caption = 'Overtime Hours';
            FieldClass = FlowField;
            CalcFormula = sum("Overtime Lines"."Hours Worked" where("Employee No"=field("Employee No."),Date=field("Overtime Date Filter")));
        }
        field(4; "Overtime Date Filter"; Date)
        {
            Caption = 'Overtime Date';
            FieldClass = FlowFilter;
        }
    }
    keys
    {
        key(PK; "Employee No.")
        {
            Clustered = true;
        }
    }
}
