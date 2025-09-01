page 52203590 "Hr Activities"
{
    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "Hr Cue";
    //    Permissions = tabledata "Hr Cue" = rm;
    ApplicationArea = all;
    UsageCategory = Administration;
    layout
    {

        area(content)
        {
            cuegroup("Leave Shortcuts")
            {
                Caption = 'For Release';
                field("Leave Applications - Open"; Rec."Leave Applications - Open")
                {
                    ApplicationArea = all;
                    DrillDownPageID = "Leave Application List";
                    ToolTip = 'Specifies the number of sales quotes that are not yet converted to invoices or orders.';
                    Visible = true;
                }
                field("Leave Applications-PA"; Rec."Leave Applications-PA")
                {
                    ApplicationArea = all;
                    DrillDownPageID = "Leave Application List";
                    ToolTip = 'Specifies the number of sales orders that are not fully posted.';
                }

                field("Approved Leave Applications"; Rec."Approved Leave Applications")
                {
                    ApplicationArea = all;
                    DrillDownPageID = "Leave Application List";
                    ToolTip = 'Specifies the number of sales orders that are not fully posted.';
                }
            }
            cuegroup("Contract Shortcuts")
            {
                Caption = 'Contract Shortcuts';
                field("New Contract Renewals"; Rec."New Contract Renewals")
                {
                    ApplicationArea = all;
                    Caption = 'New Contract Renewals';
                    DrillDownPageID = "Contract Renewal List";
                    ToolTip = 'Specifies the number of sales documents that are ready to ship.';

                }
                field("Contract Renewals - PA"; Rec."Contract Renewals - PA")
                {
                    ApplicationArea = all;
                    Caption = 'Contract Renewals - PA';
                    DrillDownPageID = "Contract Renewal List";
                    ToolTip = 'Specifies the number of sales documents that are partially shipped.';
                }
                field("Approved Contract Renewals"; Rec."Approved Contract Renewals")
                {
                    ApplicationArea = all;
                    Caption = 'Approved Contract Renewals';
                    DrillDownPageID = "Contract Renewal List";
                    ToolTip = 'Specifies the number of sales documents where your delivery is delayed.';
                }
            }
            cuegroup("Probation Appraisal Status")
            {
                Caption = 'Probation Appraisal Status';
                field("Probation Goal Setting"; Rec."Probation Goal Setting")
                {
                    ApplicationArea = SalesReturnOrder;
                    DrillDownPageID = "Probation Status List";
                    ToolTip = 'Specifies the number of sales return orders documents that are displayed in the Sales Cue on the Role Center. The documents are filtered by today''s date.';
                }
                field("Probation Appraisals"; Rec."Probation Appraisals")
                {
                    ApplicationArea = all;
                    DrillDownPageID = "Probation Status List";
                    ToolTip = 'Specifies the number of sales credit memos that are not yet posted.';
                }
            }
            usercontrol(SATAsyncLoader; SatisfactionSurveyAsync)
            {
                ApplicationArea = all;
                trigger ResponseReceived(Status: Integer; Response: Text)
                var
                    SatisfactionSurveyMgt: Codeunit "Satisfaction Survey Mgt.";
                begin
                    // SatisfactionSurveyMgt.TryShowSurvey(Status, Response);
                end;

                trigger ControlAddInReady();
                begin
                    IsAddInReady := true;
                    CheckIfSurveyEnabled();
                end;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Set Up Cues")
            {
                ApplicationArea = all;
                Caption = 'Set Up Cues';
                Image = Setup;
                ToolTip = 'Set up the cues (status tiles) related to the role.';

                trigger OnAction()
                var
                    CueRecordRef: RecordRef;
                begin
                    CueRecordRef.GetTable(Rec);
                    CuesAndKpis.OpenCustomizePageForCurrentUser(CueRecordRef.Number);
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    var
        TaskParameters: Dictionary of [Text, Text];
    begin
        TaskParameters.Add('View', Rec.GetView());
        if CalcTaskId <> 0 then
            if CurrPage.CancelBackgroundTask(CalcTaskId) then;
        CurrPage.EnqueueBackgroundTask(CalcTaskId, Codeunit::"SO Activities Calculate", TaskParameters, 120000, PageBackgroundTaskErrorLevel::Warning);
    end;

    trigger OnAfterGetRecord()
    var
        DocExchServiceSetup: Record "Doc. Exch. Service Setup";
    begin
        ShowDocumentsPendingDodExchService := false;
        if DocExchServiceSetup.Get() then
            ShowDocumentsPendingDodExchService := DocExchServiceSetup.Enabled;
    end;

    trigger OnOpenPage()
    var
        RoleCenterNotificationMgt: Codeunit "Role Center Notification Mgt.";
        ConfPersonalizationMgt: Codeunit "Conf./Personalization Mgt.";
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
        RoleCenterNotificationMgt.ShowNotifications();
        ConfPersonalizationMgt.RaiseOnOpenRoleCenterEvent();
    end;

    trigger OnPageBackgroundTaskCompleted(TaskId: Integer; Results: Dictionary of [Text, Text])
    var
        SOActivitiesCalculate: Codeunit "SO Activities Calculate";
        PrevUpdatedOn: DateTime;
    begin
        if TaskId <> CalcTaskId then
            exit;

        CalcTaskId := 0;

        CurrPage.Update();
    end;

    var
        CuesAndKpis: Codeunit "Cues And KPIs";
        AverageDaysDelayed: Decimal;
        ReadyToShip: Integer;
        PartiallyShipped: Integer;
        DelayedOrders: Integer;
        CalcTaskId: Integer;
        ShowDocumentsPendingDodExchService: Boolean;
        IsAddInReady: Boolean;
        IsPageReady: Boolean;

    local procedure CheckIfSurveyEnabled()
    var
        SatisfactionSurveyMgt: Codeunit "Satisfaction Survey Mgt.";
        CheckUrl: Text;
    begin
        if not IsAddInReady then
            exit;
        if not IsPageReady then
            exit;
        // if not SatisfactionSurveyMgt.DeactivateSurvey() then
        //     exit;
        // if not SatisfactionSurveyMgt.TryGetCheckUrl(CheckUrl) then
        //     exit;
        //CurrPage.SATAsyncLoader.SendRequest(CheckUrl, SatisfactionSurveyMgt.GetRequestTimeoutAsync());
    end;
}

