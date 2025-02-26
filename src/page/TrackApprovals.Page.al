page 52203872 "Track Approvals"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Approval Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    Applicationarea = all;
                }
                field("Sender ID"; Rec."Sender ID")
                {
                    Applicationarea = all;
                }
                field("Approver ID"; Rec."Approver ID")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Sequence No."; Rec."Sequence No.")
                {
                    Applicationarea = all;
                }
                field("Date-Time Sent for Approval"; Rec."Date-Time Sent for Approval")
                {
                    Applicationarea = all;
                }
                field("Approval Date"; Rec."Last Date-Time Modified")
                {
                    Caption = 'Approval Date';
                }
            }
        }
    }

    actions
    {
    }
}

