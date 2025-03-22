table 52203751 "Insurance Header"
{
    Caption = 'Insurance Header';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            TableRelation = Employee."No.";
            trigger OnValidate()
            var
            Emp: Record Employee;
            begin
                if Emp.Get("Employee No.") then begin
                    "Employee Name" := Emp.FullName();
                    "Payroll Grade" := Emp."Payroll Grade";
                end;
            end;
        }
        field(3; "Employee Name"; Text[100])
        {
            Caption = 'Employee Name';
        }
        field(4; "Payroll Grade"; Text[10])
        {
            Caption = 'Payroll Grade';
        }
        field(5; Underwriter; Code[20])
        {
            Caption = 'Underwriter';
            TableRelation = Vendor."No.";
            trigger OnValidate()
            var
            Vend: Record Vendor;
            begin
                if Vend.Get(Underwriter) then
                    "Underwriter Name" := Vend.Name;
            end;
        }
        field(6; "Underwriter Name"; Text[100])
        {
            Caption = 'Underwriter Name';
        }
        field(7; "Policy Class"; Code[30])
        {
            Caption = 'Policy Class';
        }
        field(8; "Policy Type"; Code[30])
        {
            Caption = 'Policy Type';
            TableRelation = "Policy Types";
        }
        field(9; "Policy Description"; Text[100])
        {
            Caption = 'Policy Description';
        }
        field(10; "Policy No."; Code[30])
        {
            Caption = 'Policy No.';
        }
        field(11; "Policy Start Date"; Date)
        {
            Caption = 'Policy Start Date';
        }
        field(12; "Policy End Date"; Date)
        {
            Caption = 'Policy End Date';
        }
        field(13; "Policy Status"; Enum "Policy Status")
        {
            Caption = 'Policy Status';
        }
        field(14;"Job Title";Text[100])
        {
            Caption = 'Job Title';
        }
        field(15; "Underwriter Policy Type"; Code[30])
        {
            TableRelation = "Underwriter Policy Types"."Policy Code" where(Underwriter=field(Underwriter));
        }

    }
    keys
    {
        key(PK;"Employee No.",Underwriter)
        {
            Clustered = true;
        }
    }
}
