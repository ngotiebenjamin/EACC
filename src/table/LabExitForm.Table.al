table 52203596 "Lab Exit Form"
{

    fields
    {
        field(1; "Employee no"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Exit no"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(4; "Lab Item"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(5; Returned; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No,N/A';
            OptionMembers = " ",Yes,No,"N/A";
        }
        field(6; Number; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Form No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee no", "Line No", "Exit no")
        {
        }
    }

    fieldgroups
    {
    }
}

