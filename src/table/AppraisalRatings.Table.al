table 52203437 "Appraisal Ratings"
{
    DrillDownPageID = "Appraisal Ratings";
    LookupPageID = "Appraisal Ratings";

    fields
    {
        field(1; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(2; Rating; Text[50])
        {
        }
        field(3; "Rating Description"; Text[50])
        {
        }
        field(4; Percentage; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(5; "Lower Limit"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Upper Limit"; Decimal)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

