table 52203546 "Hr Job Responsibility"
{

    fields
    {
        field(1; "Job ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(2; "Responsibility Description"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Job ID", "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

