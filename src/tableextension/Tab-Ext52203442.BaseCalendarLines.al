tableextension 52203442 CustomizedCalendarChange extends "Customized Calendar Change"
{
    fields
    {
        // Add changes to table fields here
        field(50000; Holiday; Boolean)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                Nonworking := Holiday;
            end;
        }
    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}