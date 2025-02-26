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
}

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
}

