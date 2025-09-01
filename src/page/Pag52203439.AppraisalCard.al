page 52203439 "Appraisal Card"
{
    DeleteAllowed = true;
    InsertAllowed = true;
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Appraisal Header";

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
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                    Applicationarea = all;
                }
                field("Appraisal Start Date"; Rec."Appraisal Start Date")
                {
                    Applicationarea = all;
                }
                field("Goal Setting Start Date"; Rec."Goal Setting Start Date")
                {
                    Applicationarea = all;
                }
                field("Goal Setting End Date"; Rec."Goal Setting End Date")
                {
                    Applicationarea = all;
                }
                field("MY Start Date"; Rec."MY Start Date")
                {
                    Applicationarea = all;
                }
                field("MY End Date"; Rec."MY End Date")
                {
                    Applicationarea = all;
                }
                field("EY Start Date"; Rec."EY Start Date")
                {
                    Applicationarea = all;
                }
                field("EY End Date"; Rec."EY End Date")
                {
                    Applicationarea = all;
                }
                field("GS Appraisee Comment";Rec."GS Appraisee Comment")
                {
                    ApplicationArea = All;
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
                field("Supervisor Two"; Rec."Supervisor Two")
                {
                    Applicationarea = all;
                }
                field("Supervisor Two Name"; Rec."Supervisor[2] Name")
                {
                    Applicationarea = all;
                }
                field("Supervisor Two UserID"; Rec."Supervisor[2] UserID")
                {
                    Applicationarea = all;
                }
                field("Second Supervisor EndYear Comments"; Rec."Supervisor Two Comments")
                {
                    Applicationarea = all;
                }
                field("Supervisor EndYear Overall Comments"; Rec."Supervisor Overall Comments")
                {
                    Applicationarea = all;
                }
                field("End Year Score";Rec."End Year Score")
                {
                    Applicationarea =All;
                }
                field("Overall Score"; Rec."Overall Score")
                {
                    Applicationarea = all;
                }
                field("GS Supervisor One Comments"; Rec."GS Supervisor One Comments")
                {
                    Applicationarea = all;
                }
                field("GS Supervisor Two Comments"; Rec."GS Supervisor Two Comments")
                {
                    Applicationarea = all;
                }
                field("GS Sup 1 Rejection Comment"; Rec."GS Sup 1 Rejection Comment")
                {
                    Applicationarea = all;
                }
                field("GS Sup 2 Rejection Comment"; Rec."GS Sup 2 Rejection Comment")
                {
                    Applicationarea = all;
                }
             
                field("Supervisor EndYear Rejection Comments"; Rec."Supervisor Rejection Comments")
                {
                    Applicationarea = all;
                }
                field("Second Supervisor EndYear Rejection Comments"; Rec."SupersorTwo Rejection Comments")
                {
                    Applicationarea = all;
                }
                
                field("Is Long Term"; Rec."Is Long Term")
                {
                    Applicationarea = all;
                }
                
                field("MY Supervisor One Comments"; Rec."SupervisorOne MidYear Comments")
                {
                    Applicationarea = all;
                }
                field("MY Supervisor Two Comments"; Rec."Supersor Two Mid Year Comments")
                {
                    Applicationarea = all;
                }
                   field("MY Supervisor One Rejection Comment"; Rec."SupMidYearRejection Comment")
                {
                    Applicationarea = all;
                }
                field("MY Supervisor Two Rejection Comment"; Rec."SupTwoMidYearRejectionComment")
                {
                    Applicationarea = all;
                }
                field("Mid Year Score";Rec."Mid Year Score")
                {
                    ApplicationArea = All;
                }

                field("Mid Year Overrall rating"; Rec."Mid Year Overrall rating")
                {
                    Applicationarea = all;
                }
                field("MidYear Employee Comment"; Rec."Mid Year Employee Comment")
                {
                    Applicationarea = all;
                }
                field("EndYear Employee Comment"; Rec."End Year Employee Comment")
                {
                    Applicationarea = all;
                }
                field("Appraisal Status";Rec."EY Appraisal Status")
                {
                    Applicationarea = all;
                }
            }
            group(Status)
            {
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Goal Setting Status"; Rec."Goal Setting Status")
                {
                    Applicationarea = all;
                }
                field("MY Appraisal Status"; Rec."MY Appraisal Status")
                {
                    Applicationarea = all;
                }
                field("EY Appraisal Status"; Rec."EY Appraisal Status")
                {
                    Applicationarea = all;
                }
              
            }
            group(Control27)
            {
                Editable = ActionEditable;
                ShowCaption = false;
                Visible = ActionVisible;
                field("Recomended Action"; Rec."Recomended Action")
                {
                    Applicationarea = all;
                }
            }
            part(Employee_Appraisal_KRAs; "Employee Appraisal KRAs")
            {
                Caption = 'Key Result Areas';
                Editable = IsPageEditable;
                SubPageLink = "Appraisal No" = FIELD("Appraisal No"),
                              "Employee No" = FIELD("Employee No");
            }
            part(Employee_Appraisal_Competence; "Employee Appraisal Competence")
            {
                Editable = IsPageEditable;
                SubPageLink = "Appraisal Code" = FIELD("Appraisal No"),
                              "Employee Code" = FIELD("Employee No");
            }
            part(Areas_of_Further_Development; "Areas of Further Development")
            {
                Editable = IsPageEditable;
                SubPageLink = "Appraisal No." = FIELD("Appraisal No"),
                              "Employee No." = FIELD("Employee No");
            }
            part(Weakness_Development_Plan; "Weakness Development Plan")
            {
                Caption = 'Support Required';
                SubPageLink = "Appraisal No." = FIELD("Appraisal No"),
                              "Employee No." = FIELD("Employee No");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(TestNotification)
            {
                Caption = 'Test Notification';
                Image = SendConfirmation;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;
                Applicationarea = all;
                trigger OnAction()
                var
                HRNotificationHandler: Codeunit "HR Notification Handler";
                begin
                    HRNotificationHandler.SendTargetsSubmissionNotification(Rec."Appraisal No",Rec."Employee Name",Rec."Appraisal Period",Rec."Supervisor Name",'james.muema@iansoftltd.com','https://www.iansoftltd.com/');
                end;
            }
            action("Send To Supervisor")
            {
                Image = SendConfirmation;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = SendToLineVisible;
                Applicationarea = all;
                trigger OnAction()
                begin
                    if Rec."Goal Setting Status" in [Rec."Goal Setting Status"::New] then begin
                        if not Confirm('Are you sure you want to send the set objectives for appraisal?') then
                            exit;
                        AppraisalStatusChange.IanSendGoalSettingForApproval(Rec."Appraisal No", Rec."Employee No", true, '');
                    end;

                    if (Rec."MY Appraisal Status" in [Rec."MY Appraisal Status"::"Appraisee Level"]) then begin
                        if not Confirm('Are you sure you want to send it to Supervisor?') then
                            exit;
                        AppraisalStatusChange.IanSendMYAppraisalForApproval(Rec."Appraisal No", Rec."Employee No", true, '');
                    end;

                    if (Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::"Appraisee Level"]) then begin
                        if not Confirm('Are you sure you want to send it to Supervisor?') then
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
                Applicationarea = all;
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
            action("Send To Supervisor Two")
            {
                Image = SendConfirmation;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = SendToOverviewVisible;
                Applicationarea = all;
                trigger OnAction()
                begin
                    if Rec."Goal Setting Status" in [Rec."Goal Setting Status"::"Supervisor Level"] then begin
                        if not Confirm('Are you sure you want to send it back to Supervisor Two?') then
                            exit;
                        AppraisalStatusChange.IanSendGoalSettingToOverview(Rec."Appraisal No", Rec."Employee No", true, '');
                    end;

                    if (Rec."MY Appraisal Status" in [Rec."MY Appraisal Status"::"Supervisor Level"]) then begin
                        if not Confirm('Are you sure you want to send it back to Supervisor Two?') then
                            exit;
                        AppraisalStatusChange.IanSendMYAppraisalToOverViewManager(Rec."Appraisal No", Rec."Employee No", true, '');
                    end;

                    if (Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::"Supervisor Level"]) then begin
                        if not Confirm('Are you sure you want to send it back to Supervisor Two?') then
                            exit;
                        AppraisalStatusChange.IanSendEYAppraisalToOverview(Rec."Appraisal No", Rec."Employee No", true, '');
                    end;
                end;
            }
            action("Send Back To Supervisor")
            {
                Image = Return;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = SendBackToLineVisible;

                Applicationarea = all;
                trigger OnAction()
                begin

                    if Rec."Goal Setting Status" in [Rec."Goal Setting Status"::"Supervisor Two"] then begin
                        if not Confirm('Are you sure you want to send it back Supervisor?') then
                            exit;
                        AppraisalStatusChange.IanSendGoalSettingBackToLineManager(Rec."Appraisal No", Rec."Employee No", true, '', '');
                    end;

                    if (Rec."MY Appraisal Status" in [Rec."MY Appraisal Status"::"Supervisor Two"]) then begin
                        if not Confirm('Are you sure you want to send it back Supervisor?') then
                            exit;
                        AppraisalStatusChange.IanSendMYAppraisaBackLineManager(Rec."Appraisal No", Rec."Employee No", true, '', '');
                    end;

                    if (Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::"Supervisor Two", Rec."EY Appraisal Status"::"Agreement Level"]) then begin
                        if not Confirm('Are you sure you want to send it back Supervisor?') then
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
                Applicationarea = all;

                trigger OnAction()
                begin
                    if (Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::"Supervisor Level"]) then begin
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
                Applicationarea = all;
                trigger OnAction()
                begin
                    if Rec."Goal Setting Status" in [Rec."Goal Setting Status"::"Supervisor Two"] then begin
                        if not Confirm('Are you sure you want to approve?') then
                            exit;
                        AppraisalStatusChange.IanApproveGoalSetting(Rec."Appraisal No", Rec."Employee No", true);
                    end;

                    if (Rec."MY Appraisal Status" in [Rec."MY Appraisal Status"::"Supervisor Two"]) then begin
                        if not Confirm('Are you sure you want to approve?') then
                            exit;
                        AppraisalStatusChange.IanApproveMYAppraisal(Rec."Appraisal No", Rec."Employee No", true, '');
                    end;

                    if (Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::"Supervisor Two"]) then begin
                        if not Confirm('Are you sure you want to approve?') then
                            exit;
                        AppraisalStatusChange.IanApproveEYAppraisal(Rec."Appraisal No", Rec."Employee No", true, '');
                    end;
                end;
            }
            action("Nullify Appraisal")
            {
                Image = Close;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Applicationarea = all;
                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to nullify the appraisal?') then
                        exit;

                    Rec."Goal Setting Status" := Rec."Goal Setting Status"::Nullified;
                    Rec."MY Appraisal Status" := Rec."MY Appraisal Status"::Nullified;
                    Rec."EY Appraisal Status" := Rec."EY Appraisal Status"::Nullified;
                    if Rec.Modify(true) then
                        Message('Successfuly nullified');
                    CurrPage.Close;
                end;
            }
            action("Appraisal Summary")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                Applicationarea = all;
                trigger OnAction()
                begin
                    Rec.Reset();
                    Rec.SetRange("Appraisal No", Rec."Appraisal No");
                    if Rec.FindFirst() then
                        REPORT.Run(Report::"Appraisal Summary", true, false, Rec);
                end;
            }
            action("Appraisal Comments")
            {
                ApplicationArea = All;
                RunObject = Page "Appraisal Comments";
                RunPageLink =  "Appraisal No" = field("Appraisal No");
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if GuiAllowed then
        IanControlPageAppearance();
    end;

    trigger OnAfterGetRecord()
    begin
        if GuiAllowed then
        IanControlPageAppearance();
       // CurrPage.EnqueueBackgroundTask()
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Is Long Term" := true;
    end;

    trigger OnOpenPage()
    begin
        if GuiAllowed then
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
        IsPageEditable: Boolean;
        IanSoftFactory: Codeunit IanSoftFactory;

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


        if (Rec."Goal Setting Status" in [Rec."Goal Setting Status"::"Supervisor Two"]) or (Rec."MY Appraisal Status" in [Rec."MY Appraisal Status"::"Supervisor Two"])
          or (Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::"Supervisor Two"]) then begin
            SendBackToLineVisible := true;
            ApproveVisible := true;
            ActionVisible := true;
        end else begin
            SendBackToLineVisible := false;
            ApproveVisible := false;
        end;

        if Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::"Agreement Level"] then begin
            SendBackToLineVisible := true;
        end;

        if Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::Closed] then begin
            TrainingVisible := true;
            ActionVisible := true;
        end;
        IsPageEditable := true;
    end;
}

