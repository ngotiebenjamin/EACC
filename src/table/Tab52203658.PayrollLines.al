table 52203658 "Payroll Lines"
{
    Caption = 'Payroll Lines';
   fields
    {
        field(1; "Doc No"; Date)
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Employee No"; Code[50])
        {
            DataClassification = ToBeClassified;

        }
        field(3; "Basic Pay"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(4; "Allowances"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(5; "Gross Pay"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(6; "SHIF"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(7; "NSSF"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(8; "PAYE"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(9; "Pension"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(10; "Other Deductions"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(11; "Net Pay"; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(12; "Employee Name"; Text[100])
        {
            DataClassification = ToBeClassified;

        }
        field(13; "Deparment"; Code[50])
        {
            DataClassification = ToBeClassified;

        }
        field(14; "Branch"; Code[50])
        {
            DataClassification = ToBeClassified;

        }
        field(15; "Job Title"; Text[100])
        {
            DataClassification = ToBeClassified;

        }
    }

    keys
    {
        key(Key1; "Doc No", "Employee No")
        {
            Clustered = true;
        }
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}