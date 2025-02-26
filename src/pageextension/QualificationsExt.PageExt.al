pageextension 52203431 "Qualifications Ext" extends Qualifications
{
    layout
    {
        addafter("Qualified Employees")
        {
            field("For Training"; Rec."For Training")
            {
                ApplicationArea = all;
            }
        }


    }
}

