pageextension 52203437 AApprovalCommentsExt extends "Approval Comments"
{
    layout
    {
        // Add changes to page layout here
        addafter("Date and Time")
        {
            field("Record ID to Approve"; Rec."Record ID to Approve")
            {
                ApplicationArea = all;
            }
            field("Table ID"; Rec."Table ID")
            {
                ApplicationArea = all;
            }
            field("Document No."; Rec."Document No.")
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