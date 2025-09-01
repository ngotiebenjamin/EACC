table 52203735 "Update Employee Data"
{

    fields
    {
        field(1; "Emp No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "E-mial"; Text[100])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Emp No.")
        {
        }
    }

    fieldgroups
    {
    }
}

