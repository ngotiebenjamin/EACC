page 52203814 "SC Appraisal Card"
{
    DeleteAllowed = true;
    InsertAllowed = true;
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Succession Appraisal Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = IsPageEditable;
                field("Appraisal No"; Rec."Appraisal No")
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
                field("Employee User Id"; Rec."Employee User Id")
                {
                    Applicationarea = all;
                }
                field("Level/Grade"; Rec."Level/Grade")
                {
                    Applicationarea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Applicationarea = all;
                }
                field("Supervisor No"; Rec."Supervisor No")
                {
                    Applicationarea = all;
                }
                field("Supervisor Name"; Rec."Supervisor Name")
                {
                    Applicationarea = all;
                }
                field("Supervisor User Id"; Rec."Supervisor User Id")
                {
                    Applicationarea = all;
                }
                field("Overview Manager"; Rec."Overview Manager")
                {
                    Applicationarea = all;
                }
                field("Overview Manager Name"; Rec."Overview Manager Name")
                {
                    Applicationarea = all;
                }
                field("Overview Manager UserID"; Rec."Overview Manager UserID")
                {
                    Applicationarea = all;
                }
                field("Over View Manager Comments"; Rec."Over View Manager Comments")
                {
                    Applicationarea = all;
                }
                field("Supervisor Overall Comments"; Rec."Supervisor Overall Comments")
                {
                    Applicationarea = all;
                }
                field("Overall Score"; Rec."Overall Score")
                {
                    Applicationarea = all;
                }
                field("Probation End date"; Rec."Appraisal End Date")
                {
                    Applicationarea = all;
                }
                field("Probation Start Date"; Rec."Appraisal Start Date")
                {
                    Applicationarea = all;
                }
                field("Overview Rejection Comments"; Rec."Overview Rejection Comments")
                {
                    Applicationarea = all;
                }
                field("Supervisor Rejection Comments"; Rec."Supervisor Rejection Comments")
                {
                    Applicationarea = all;
                }
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                    Applicationarea = all;
                }
            }
            group(Status)
            {
                field("Goal Setting Status"; Rec."Goal Setting Status")
                {
                    Applicationarea = all;
                }
                field("Appraisal Status"; Rec."EY Appraisal Status")
                {
                    Applicationarea = all;
                }
            }
            group("Action Recomendation")
            {
                Editable = IsPageEditable;
                field("Succession Recomended Action"; Rec."Succession Recomended Action")
                {
                    Applicationarea = all;
                }
            }
            part(Control14; "Employee Appraisal KRAs NE")
            {
                Editable = IsPageEditable;
                SubPageLink = "Appraisal No" = FIELD("Appraisal No"),
                              "Employee No" = FIELD("Employee No");
            }
            part(Control32; "Employee Appraisal Competence")
            {
                Editable = IsPageEditable;
                SubPageLink = "Appraisal Code" = FIELD("Appraisal No"),
                              "Employee Code" = FIELD("Employee No");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Send To Line Manager")
            {
                Image = SendConfirmation;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = SendToLineVisible;

                trigger OnAction()
                begin
                    if Rec."Goal Setting Status" in [Rec."Goal Setting Status"::New] then begin
                        if not Confirm('Are you sure you want to send the set objectives for appraisal?') then
                            exit;
                        AppraisalStatusChange.IanSendGoalSettingForApproval(Rec."Appraisal No", Rec."Employee No", true, '');
                    end;

                    if (Rec."MY Appraisal Status" in [Rec."MY Appraisal Status"::"Appraisee Level"]) then begin
                        if not Confirm('Are you sure you want to send it to Line Manager?') then
                            exit;
                        AppraisalStatusChange.IanSendMYAppraisalForApproval(Rec."Appraisal No", Rec."Employee No", true, '');
                    end;

                    if (Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::"Appraisee Level"]) then begin
                        if not Confirm('Are you sure you want to send it to line manager?') then
                            exit;
                        AppraisalStatusChange.IanSendEYAppraisalForApproval(Rec."Appraisal No", Rec."Employee No", true, '');
                    end;
                end;
            }
            action("Send Back To Appraisee")
            {
                Image = Return;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = SendBackToAppraiseeVisible;

                trigger OnAction()
                begin

                    if Rec."Goal Setting Status" in [Rec."Goal Setting Status"::"Supervisor Level"] then begin
                        if not Confirm('Are you sure you want to send it back to appraisee?') then
                            exit;
                        AppraisalStatusChange.IanSendGoalSettingBackToAppraisee(Rec."Appraisal No", Rec."Employee No", true, '', '');
                    end;

                    if (Rec."MY Appraisal Status" in [Rec."MY Appraisal Status"::"Supervisor Level"]) then begin
                        if not Confirm('Are you sure you want to send it back to appraisee?') then
                            exit;
                        AppraisalStatusChange.IanSendMYAppraisaBackToAppraisee(Rec."Appraisal No", Rec."Employee No", true, '', '');
                    end;

                    if (Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::"Supervisor Level"]) then begin
                        if not Confirm('Are you sure you want to to send it back to appraisee?') then
                            exit;
                        AppraisalStatusChange.IanSendEYAppraisaBackToAppraisee(Rec."Appraisal No", Rec."Employee No", true, '', '');
                    end;
                end;
            }
            action("Send To Overview Manager")
            {
                Image = SendConfirmation;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = SendToOverviewVisible;

                trigger OnAction()
                begin
                    if rec."Goal Setting Status" in [rec."Goal Setting Status"::"Supervisor Level"] then begin
                        if not Confirm('Are you sure you want to send it back to overview manager?') then
                            exit;
                        AppraisalStatusChange.IanSendGoalSettingToOverview(Rec."Appraisal No", Rec."Employee No", true, '');
                    end;

                    if (rec."MY Appraisal Status" in [rec."MY Appraisal Status"::"Supervisor Level"]) then begin
                        if not Confirm('Are you sure you want to send it back to overview manager?') then
                            exit;
                        AppraisalStatusChange.IanSendMYAppraisalToOverViewManager(Rec."Appraisal No", Rec."Employee No", true, '');
                    end;

                    if (rec."EY Appraisal Status" in [rec."EY Appraisal Status"::"Supervisor Level"]) then begin
                        if not Confirm('Are you sure you want to send it back to overview manager?') then
                            exit;
                        AppraisalStatusChange.IanSendEYAppraisalToOverview(Rec."Appraisal No", Rec."Employee No", true, '');
                    end;
                end;
            }
            action("Send Back To Line Manager")
            {
                Image = Return;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = SendBackToLineVisible;

                trigger OnAction()
                begin

                    if Rec."Goal Setting Status" in [Rec."Goal Setting Status"::"Overview Manager"] then begin
                        if not Confirm('Are you sure you want to send it back Line manager?') then
                            exit;
                        AppraisalStatusChange.IanSendGoalSettingBackToLineManager(Rec."Appraisal No", Rec."Employee No", true, '', '');
                    end;

                    if (Rec."MY Appraisal Status" in [Rec."MY Appraisal Status"::"Overview Manager"]) then begin
                        if not Confirm('Are you sure you want to send it back Line manager?') then
                            exit;
                        AppraisalStatusChange.IanSendMYAppraisaBackLineManager(Rec."Appraisal No", Rec."Employee No", true, '', '');
                    end;

                    if (Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::"Overview Manager", Rec."EY Appraisal Status"::"Agreement Level"]) then begin
                        if not Confirm('Are you sure you want to send it back Line manager?') then
                            exit;
                        AppraisalStatusChange.IanSendEYAppraisaBackToLineManager(Rec."Appraisal No", Rec."Employee No", true, '', '');
                    end;
                end;
            }
            action("Send To Appraisee For Agreement")
            {
                Image = SendConfirmation;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = SendToAgreementVisible;

                trigger OnAction()
                begin
                    if (rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::"Supervisor Level"]) then begin
                        if not Confirm('Are you sure you want to send it to appraisee for agreement') then
                            exit;
                        AppraisalStatusChange.IanSendEYAppraisalToAgreementLevel(Rec."Appraisal No", Rec."Employee No", true, '');
                    end;
                end;
            }
            action(Approve)
            {
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = ApproveVisible;

                trigger OnAction()
                begin
                    if Rec."Goal Setting Status" in [Rec."Goal Setting Status"::"Overview Manager"] then begin
                        if not Confirm('Are you sure you want to approve?') then
                            exit;
                        AppraisalStatusChange.IanApproveGoalSetting(Rec."Appraisal No", Rec."Employee No", true);
                    end;

                    if (Rec."MY Appraisal Status" in [Rec."MY Appraisal Status"::"Overview Manager"]) then begin
                        if not Confirm('Are you sure you want to approve?') then
                            exit;
                        AppraisalStatusChange.IanApproveMYAppraisal(Rec."Appraisal No", Rec."Employee No", true, '');
                    end;

                    if (Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::"Overview Manager"]) then begin
                        if not Confirm('Are you sure you want to approve?') then
                            exit;
                        AppraisalStatusChange.IanApproveEYAppraisal(Rec."Appraisal No", Rec."Employee No", true, '');
                    end;
                end;
            }
            action("Transfer To Interview")
            {
                Image = TransferToLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to transfer the employedetails to recuitment?') then
                        exit;
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IanControlPageAppearance();
    end;

    trigger OnAfterGetRecord()
    begin
        IanControlPageAppearance();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."New Employee" := true;
        //HrAppraisalManagement.IanCreateAppraisalCompetenceLines("Employee No","Appraisal No");
    end;

    trigger OnOpenPage()
    begin
        IanControlPageAppearance();
    end;

    var
        AppraisalStatusChange: Codeunit "Appraisal Status Change";
        SendToLineVisible: Boolean;
        SendBackToAppraiseeVisible: Boolean;
        SendToOverviewVisible: Boolean;
        SendBackToLineVisible: Boolean;
        ApproveVisible: Boolean;
        SendToAgreementVisible: Boolean;
        TrainingVisible: Boolean;
        ActionVisible: Boolean;
        ActionEditable: Boolean;
        Text00001: Label 'Send Via Mail,Preview,Cancel';
        SelectedOption: Integer;
        AppraisalHeader: Record "Appraisal Header";
        IanSoftFactory: Codeunit IanSoftFactory;
        AttachementFilePaths: Record "Attachement File Paths";
        ProbationExtension: Report "Probation Extension";
        PortalReports: Codeunit "Portal Reports";
        FileName: Text;
        SenderName: Text;
        SenderAddress: Text;
        Recipient: Text;
        subject: Text;
        Body: Text;
        Employee: Record Employee;
        ProbationConfirmationLetter: Report "Probation Confirmation Letter";
        HrAppraisalManagement: Codeunit "Hr Appraisal Management";
        IsPageEditable: Boolean;
        JobApplicationManagement: Codeunit "Job Application Management";

    local procedure IanControlPageAppearance()
    begin
        SendBackToAppraiseeVisible := false;
        SendBackToLineVisible := false;
        SendToAgreementVisible := false;
        ActionVisible := false;
        ApproveVisible := false;
        SendToLineVisible := false;
        SendToOverviewVisible := false;
        ActionEditable := false;
        TrainingVisible := false;
        if (Rec."Goal Setting Status" in [Rec."Goal Setting Status"::New]) or (Rec."MY Appraisal Status" in [Rec."MY Appraisal Status"::"Appraisee Level"])
          or (Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::"Appraisee Level"]) then
            SendToLineVisible := true
        else
            SendToLineVisible := false;

        if (Rec."Goal Setting Status" in [Rec."Goal Setting Status"::"Supervisor Level"]) or (Rec."MY Appraisal Status" in [Rec."MY Appraisal Status"::"Supervisor Level"])
          or (Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::"Supervisor Level"]) then begin
            SendBackToAppraiseeVisible := true;
            SendToOverviewVisible := true;
            SendToAgreementVisible := true;
            TrainingVisible := true;
            ActionVisible := true;
        end else begin
            SendBackToAppraiseeVisible := false;
            SendToOverviewVisible := false;
        end;

        if Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::"Supervisor Level"] then begin
            SendToAgreementVisible := true;
            ActionEditable := true;
        end else
            SendToAgreementVisible := false;


        if (Rec."Goal Setting Status" in [Rec."Goal Setting Status"::"Overview Manager"]) or (Rec."MY Appraisal Status" in [Rec."MY Appraisal Status"::"Overview Manager"])
          or (Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::"Overview Manager"]) then begin
            SendBackToLineVisible := true;
            ApproveVisible := true;
            ActionVisible := true;
        end else begin
            SendBackToLineVisible := false;
            ApproveVisible := false;
        end;

        if rec."EY Appraisal Status" in [rec."EY Appraisal Status"::"Agreement Level"] then begin
            SendBackToLineVisible := true;
        end;

        if rec."EY Appraisal Status" in [rec."EY Appraisal Status"::Closed] then begin
            TrainingVisible := true;
            ActionVisible := true;
        end;

        if IanSoftFactory.IanIsWebServiceUser(UserId) then
            IsPageEditable := true
        else
            IsPageEditable := false;
    end;
}

