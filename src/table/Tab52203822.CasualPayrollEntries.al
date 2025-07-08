table 52203822 "Casual Payroll Entries"
{
    Caption = 'Casual Payroll Entries';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Request No."; Code[20])
        {
            Caption = 'Request No.';
        }
        field(2; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            TableRelation = Employee."No.";
            trigger OnValidate()
            var
                Emp: Record Employee;
            begin
                Emp.Get("Employee No.");
                "Employee Name" := Emp.FullName();
            end;
        }
        field(3; "Transaction Code"; Code[20])
        {
            Caption = 'Transaction Code';
           
        }
        field(4; "Payroll Period"; Date)
        {
            Caption = 'Payroll Period';
        }
        field(5; "Employee Name"; Text[100])
        {
            Caption = 'Employee Name';
        }
        field(6; "Transaction Name"; Text[100])
        {
            Caption = 'Transaction Name';
        }
        field(7; "Group Text"; Text[30])
        {
            Caption = 'Group Text';
        }
        field(8; "Group Order"; Integer)
        {
            Caption = 'Group Order';
        }
        field(9; "Sub group Order"; integer)
        {
            Caption = 'Sub group Order';
        }
        field(10; "Amount"; Decimal)
        {
            Caption = 'Amount';
            DecimalPlaces = 2;
            trigger OnValidate()
            begin
             
            end;
        }
    }
    keys
    {
        key(PK; "Request No.","Employee No.","Transaction Code")
        {
            Clustered = true;
        }
        key(Key1; "Group Order","Sub group Order")
        {
        }
    }
}
