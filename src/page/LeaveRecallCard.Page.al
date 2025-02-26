page 52203685 "Leave Recall Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "leave Recall";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Recall No"; Rec."Recall No")
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Leave No.To Recall"; Rec."Leave No.To Recall")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                }
                field("Application Date"; Rec."Application Date")
                {
                    Editable = false;
                }
                field("User ID"; Rec."User ID")
                {
                    Editable = false;
                }
                field("Leave Code"; Rec."Leave Code")
                {
                    Editable = false;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Editable = false;
                }
                field("End Date"; Rec."End Date")
                {
                    Editable = false;
                }
                field("Days Applied"; Rec."Days Applied")
                {
                    Editable = false;
                }
                field("Days To Recall"; Rec."Days To Recall")
                {
                    Applicationarea = all;
                }
                field("Leave balance"; Rec."Leave balance")
                {
                    Applicationarea = all;
                }
                field("Total No Of Days"; Rec."Total No Of Days")
                {
                    Editable = false;
                }
                field(Holidays; Rec.Holidays)
                {
                    Applicationarea = all;
                }
                field("Weekend Days"; Rec."Weekend Days")
                {
                    Applicationarea = all;
                }
                field(Days; Rec.Days)
                {
                    Visible = false;
                }
                field("Balance After"; Rec."Balance After")
                {
                    Applicationarea = all;
                }
                field("Return Date"; Rec."Return Date")
                {
                    Visible = false;
                }
                field("Reporting Date"; Rec."Reporting Date")
                {
                    Applicationarea = all;
                }
                field("Leave Status"; Rec."Leave Status")
                {
                    Editable = false;
                }
                field(Comments; Rec.Comments)
                {
                    Applicationarea = all;
                }
                field("Supervisor Code"; Rec."Supervisor Code")
                {
                    Applicationarea = all;
                }
                field(Reliever; Rec.Reliever)
                {
                    Editable = false;
                }
                field("Reliever Name"; Rec."Reliever Name")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field(Posted; Rec.Posted)
                {
                    Applicationarea = all;
                }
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
                    // //TESTFIELD("Approval Status","Approval Status"::New);
                    // LeaveAppplicationLines.Reset();
                    // LeaveAppplicationLines.SETRANGE("Leave Code",'');
                    // IF LeaveAppplicationLines.FindFirst() then
                    //  LeaveAppplicationLines.DELETEALL;
                    // TESTFIELD("Days Applied");
                    // IF CONFIRM('Do you want to Submit %1 days for approval?',TRUE,"Days Applied") THEN BEGIN
                    //  Workflow.Submit(DocumentApprovals."Document Type"::Leave,"Application No","Current Level",USERID,9999999);
                    //  CurrPage.CLOSE;
                    // END;
                    //
                    // TESTFIELD("Approval Status","Approval Status"::New);
                    // TESTFIELD(Posted,FALSE);
                    Rec.TestField("Days To Recall");
                    Rec.TestField(Status, Rec.Status::New);
                    if not Confirm('Are you sure you want to send leave application for approval?') then
                        exit;
                    //
                    if ApprovalsMgmtCUst.CheckLeaveRecallApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmtCUst.OnSendLeaveRecallForApproval(Rec);
                end;
            }
            action(Approve)
            {
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
            }
            action(Reject)
            {
                Image = Reject;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
            }
            action("Cancel Approval Request")
            {
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::"Pending Approval");
                    if not Confirm('Are you sure you want to Reopen leave application?') then
                        exit;

                    if ApprovalsMgmtCUst.CheckLeaveRecallApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmtCUst.OnCancelLeaveRecallApprovalRequest(Rec);
                end;
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        //"Application Type" := "Application Type"::"1";
    end;

    var
        Employee: Record Employee;
        LeaveTypes: Record "Leave Types";
        LeaveEntries: Record "Leave Ledger Entries";
        LineNO: Integer;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        ApprovalsMgmtCUst: Codeunit "Approvals Mgmt. Ext";

}

