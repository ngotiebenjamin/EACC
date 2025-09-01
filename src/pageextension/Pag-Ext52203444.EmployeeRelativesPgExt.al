pageextension 52203444 "Employee Relatives PG Ext" extends "Employee Relatives"
{
    layout
    {
        // Add changes to page layout here
        addafter("Email Address")
        {
            field(Priority;Rec.Priority)
            {
                ApplicationArea = All;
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