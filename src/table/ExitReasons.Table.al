table 52203530 "Exit Reasons"
{
    DrillDownPageID = "Exit Reasons";
    LookupPageID = "Exit Reasons";

    fields
    {
        field(1; "Reason Code"; Code[100])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Reason Description"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(3; Self; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Human Resource"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(5; "Pay Gratuity"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(6; "End of Contract"; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Reason Code")
        {
        }
    }

    fieldgroups
    {
    }
}

