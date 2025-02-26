table 52203667 "Per Diem Rates"
{

    fields
    {
        field(1; "Job Group"; Code[30])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Transaction Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Transaction Name"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Account No"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "G/L Account"."No.";
        }
        field(5; Taxable; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Tax Relief"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Relief Days"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(8; "Daily Rate"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(9; Editable; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Job Group", "Transaction Code")
        {
        }
    }

    fieldgroups
    {
    }
}

