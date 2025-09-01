table 52203585 "Job Resp. Specifications"
{

    fields
    {
        field(1; "Job Id"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Responsibility Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(3; Specification; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Line No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Job Id", "Responsibility Line No", "Line No.")
        {
        }
    }

    fieldgroups
    {
    }
}

