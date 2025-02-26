table 52203685 "Scale COLA Tracker"
{

    fields
    {
        field(1; "Entry No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(2; Grade; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(3; Pointer; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(4; Percentage; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(5; Date; Date)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Entry No")
        {
        }
    }

    fieldgroups
    {
    }
}

