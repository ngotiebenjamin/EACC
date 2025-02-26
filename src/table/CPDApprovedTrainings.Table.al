table 52203466 "CPD Approved Trainings"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Training Calender"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(4; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Approved,Applied';
            OptionMembers = Approved,Applied;
        }
        field(5; "Target Group"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(6; Department; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(7; "CPD Approved Amount"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(8; Division; Code[50])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee No")
        {
        }
    }

    fieldgroups
    {
    }
}

