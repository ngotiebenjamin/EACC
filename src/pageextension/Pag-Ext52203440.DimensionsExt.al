pageextension 52203441 "Approval Entry Ext" extends "Approval Entries"
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        // Add changes to page actions here
        addafter("O&verdue Entries")
        {
            action(DeleteEntriew)
            {
                Caption = 'Delete Entries';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                trigger OnAction()
                var
                    ApprovalEntry: Record "Approval Entry";
                begin
                    ApprovalEntry.Reset();
                    if ApprovalEntry.FindSet() then begin
                        ApprovalEntry.DeleteAll();
                    end;
                end;
            }
        }
    }

    var
        myInt: Integer;
}
