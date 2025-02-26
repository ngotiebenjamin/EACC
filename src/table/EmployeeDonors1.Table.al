table 52203497 "Employee Donors1"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(2; "Line No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(3; "Donor Code"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(4; Percentage; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(5; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(6; "End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Curent Donor"; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee No", "Line No.")
        {
        }
    }

    fieldgroups
    {
    }
}

