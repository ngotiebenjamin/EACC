table 52203668 "Personal Account  Exit Form"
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
        field(4; "Item Description"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Item Worth"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Form No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee no", "Exit no", "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

