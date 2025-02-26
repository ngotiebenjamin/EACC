pageextension 52203432 "Relatives Ext" extends Relatives
{
    layout
    {
        // Add changes to page layout here
        addafter(Description)
        {
            field("Exempt Age Limit"; Rec."Exempt Age Limit")
            {
                ApplicationArea = all;
            }
            field("For Dependant"; Rec."For Dependant")
            {
                ApplicationArea = all;
            }
            field("Is Spouse"; Rec.Spouse)
            {
                ApplicationArea = all;
            }
        }
    }
}