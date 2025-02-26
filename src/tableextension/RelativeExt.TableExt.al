tableextension 52203434 "Relative Ext" extends Relative
{
    fields
    {
        // Add changes to table fields here
        field(50003; "Exempt Age Limit"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(50004; "For Dependant"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(50005; Spouse; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }
}

