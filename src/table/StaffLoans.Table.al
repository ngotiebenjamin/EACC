table 52203697 "Staff Loans"
{
    DrillDownPageID = "Staff Loans";
    LookupPageID = "Staff Loans";

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Loan Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Maximum Amount"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Repayment Period"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(5; Instalments; Integer)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
        }
    }

    fieldgroups
    {
    }
}

