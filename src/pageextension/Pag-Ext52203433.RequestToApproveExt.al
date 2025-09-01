pageextension 52203433 "Request To Approve Ext" extends "Requests to Approve"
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
        modify(Reject)
        {
            trigger OnAfterAction()
            var
                ApprovalMgmt: Codeunit "Approvals Mgmt.";
                ApprovalEntry: Record "Approval Entry";
            begin
                // local procedure Upda()
                // var
                //     myInt: Integer;
                // begin

                // end;
            end;
        }
    }
}



