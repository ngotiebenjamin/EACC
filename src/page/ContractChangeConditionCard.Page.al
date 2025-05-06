page 52203485 "Contract Change Condition Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Employee Change Request";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = PageEditable;
                field("No."; Rec."No.")
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Approval Entries"; Rec."Approval Entries")
                {
                    Applicationarea = all;
                }
                field("Approval Status"; Rec."Approval Status")
                {
                    Applicationarea = all;
                }
                field("Created By"; Rec."Created By")
                {
                    Applicationarea = all;
                }
            }
            part(Control6; "Contract Change Conditions Lin")
            {
                SubPageLink = "Change No" = FIELD("No."),
                              "Employee No" = FIELD("Employee No");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Send Approval Request")
            {
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.TestField("Approval Status", Rec."Approval Status"::New);
                    if not Confirm('Are you sure you want to send it for approval?') then
                        exit;


                    if ApprovalsMgmt.CheckEmployeeChangeRequestApprovalPossible(Rec) then
                        ApprovalsMgmt.OnSendEmployeeChangeRequestForApproval(Rec);
                    CurrPage.Close();
                end;
            }
            action("Cancel Approval Request")
            {
                Image = CancelApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.TestField("Approval Status", Rec."Approval Status"::"Pending Approval");
                    if not Confirm('Are you sure you want to cancel approval request?') then
                        exit;

                    if ApprovalsMgmt.CheckEmployeeChangeRequestApprovalPossible(Rec) then
                        ApprovalsMgmt.OnCancelEmployeeChangeRequestApprovalRequest(Rec);
                    CurrPage.Close();
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IanControlPageAppearance;
    end;

    trigger OnAfterGetRecord()
    begin
        IanControlPageAppearance;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Nature of Change" := Rec."Nature of Change"::"Contract Change Condition";
    end;

    trigger OnOpenPage()
    begin
        IanControlPageAppearance;
    end;

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt. Ext";
        PageEditable: Boolean;
        IanSoftFactory: Codeunit IanSoftFactory;

    local procedure IanControlPageAppearance()
    begin
        if not IanSoftFactory.IanIsWebServiceUser(UserId) then
            PageEditable := true
        else
            PageEditable := false;
    end;
}

