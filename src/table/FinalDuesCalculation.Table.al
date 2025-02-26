table 52203532 "Final Dues Calculation"
{

    fields
    {
        field(1; "Employee No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Exit No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(4; Description; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(5; Amount; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Include in Payment"; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee No.", "Line No", "Exit No")
        {
        }
    }

    fieldgroups
    {
    }
}

