table 52203484 "Employee Attachement Types"
{
    DrillDownPageID = "Employee Attachement Types";
    LookupPageID = "Employee Attachement Types";

    fields
    {
        field(1; Name; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(2; Description; Text[250])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; Name)
        {
        }
    }

    fieldgroups
    {
    }
}

