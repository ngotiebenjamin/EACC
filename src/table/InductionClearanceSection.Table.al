table 52203560 "Induction Clearance Section"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "HOD No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "HOD Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(4; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Pending,Cleared';
            OptionMembers = Pending,Cleared;
        }
        field(5; Department; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(6; Sequence; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Induction No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee No", "Induction No", Sequence)
        {
        }
    }

    fieldgroups
    {
    }
}

