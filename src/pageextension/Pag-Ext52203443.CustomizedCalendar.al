pageextension 52203443 MyExtension extends "Base Calendar Entries Subform"
{
    layout
    {
        // Add changes to page layout here
        addbefore(Nonworking)
        {
            field(Holiday; Rec.Holiday)
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}