table 52203500 "Employee Emergency Contacts CH"
{

    fields
    {
        field(1; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(2; "Employee No."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee;
        }
        field(3; "Full Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(4; Relationship; Code[40])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Phone No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Email Address"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(70000; "Change No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(70001; "Action"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Retain,Remove,New Addition';
            OptionMembers = Retain,Remove,"New Addition";
        }
    }

    keys
    {
        key(Key1; "Line No", "Employee No.", "Change No")
        {
        }
    }

    fieldgroups
    {
    }
}

