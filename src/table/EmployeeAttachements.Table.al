table 52203483 "Employee Attachements"
{

    fields
    {
        field(1; "Document No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; Name; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(3; "File path"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(4; Sent; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(5; "Date Sent"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(6; Comment; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(7; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Document No", Name)
        {
        }
    }

    fieldgroups
    {
    }
}

