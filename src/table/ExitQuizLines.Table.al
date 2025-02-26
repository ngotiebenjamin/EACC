table 52203529 "Exit Quiz Lines"
{

    fields
    {
        field(1; "Employee No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Quiz No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Exit No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(5; Question; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(6; Answer; Text[250])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee No.", "Quiz No.", "Exit No.", "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

