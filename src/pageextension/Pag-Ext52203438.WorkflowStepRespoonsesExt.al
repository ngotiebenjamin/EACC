pageextension 52203436 "Approval Entries Ext" extends "Approval Request Entries"
{
    layout
    {
        addafter("Sender ID")
        {
            field("Sender No"; Rec."Sender No")
            {
                ApplicationArea = All;
            }
            field("Sender Name"; Rec."Sender Name")
            {
                ApplicationArea = all;

            }
            field("Approver No"; Rec."Approver No")
            {
                ApplicationArea = all;
            }
            field("Approver Name"; Rec."Approver Name")
            {
                ApplicationArea = all;
            }
        }
    }
    actions
    {
        addafter("O&verdue Entries")
        {
            action(DeleteEntries)
            {
                Caption = 'Delete Entries';
                trigger OnAction()
                var
                    ApprovalEntry: Record "Approval Entry";
                begin
                    ApprovalEntry.Reset();
                    if ApprovalEntry.FindSet() then
                        ApprovalEntry.DeleteAll();
                end;
            }
        }
    }
}
