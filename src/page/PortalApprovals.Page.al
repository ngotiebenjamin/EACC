page 52203791 "Portal Approvals"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    Permissions = tabledata "Approval Entry" = rmid;
    SourceTable = "Approval Entry";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;

                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;

                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;

                }
                field(Details; Details)
                {
                    ApplicationArea = All;

                }
                field("Approver ID"; Rec."Approver ID")
                {
                    ApplicationArea = all;
                }
                field("Sender No"; Rec."Sender No")
                {
                    ApplicationArea = all;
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
                field("Record ID to Approve"; Rec."Record ID to Approve")
                {
                    ApplicationArea = all;
                }
                field("Table ID"; Rec."Table ID")
                {
                    ApplicationArea = all;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = all;
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = all;
                }
            }
        }
        area(Factboxes)
        {

        }
    }

    actions
    {
        area(Navigation)
        {
            action(Approve)
            {
                ApplicationArea = Basic;
                trigger OnAction()
                var
                PortalFactory: Codeunit "Portal Factory";
                begin
                    PortalFactory.IanApproveImprest(Rec."Document No.");
                end;
            }
        }
    }
    var
        Details, ChangeRecordDetails : Text;
        Approval: Codeunit "Approvals Mgmt. Ext";

    trigger OnAfterGetRecord()
    begin
        Details := Rec.RecordDetails();
    end;
}