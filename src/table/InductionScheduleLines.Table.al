table 52203567 "Induction Schedule Lines"
{

    fields
    {
        field(1; "Schedule No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Employee Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Global Dimension 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Global Dimension 2 Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Global Dimension 3 Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(7; "Job Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Job Description"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(9; "E-mail"; Text[70])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Schedule No", "Employee No")
        {
        }
    }

    fieldgroups
    {
    }
}

