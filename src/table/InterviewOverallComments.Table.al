table 52203571 "Interview Overall Comments"
{

    fields
    {
        field(1; "Applicant No"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Member No"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(3; Comments; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Applicant No", "Member No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

