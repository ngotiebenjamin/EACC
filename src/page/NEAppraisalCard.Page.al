page 52203718 "NE Appraisal Card"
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
                field("Probation Recomended Action"; Rec."Probation Recomended Action")
                {
                    Applicationarea = all;
                }
            }
            part(Employee_Appraisal_KRAs_NE; "Employee Appraisal KRAs NE")
            {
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
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Appraisal Summary")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.Reset();
                    Rec.SetRange("Appraisal No", Rec."Appraisal No");
                    if Rec.FindFirst() then
                        REPORT.Run(Report::"Appraisal Summary", true, false, Rec);
                end;
            }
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
                    if Rec."Goal Setting Status" in [Rec."Goal Setting Status"::"Supervisor Level"] then begin
                        if not Confirm('Are you sure you want to send it back to overview manager?') then
                            exit;
                        AppraisalStatusChange.IanSendGoalSettingToOverview(Rec."Appraisal No", Rec."Employee No", true, '');
                    end;

                    if (Rec."MY Appraisal Status" in [Rec."MY Appraisal Status"::"Supervisor Level"]) then begin
                        if not Confirm('Are you sure you want to send it back to overview manager?') then
                            exit;
                        AppraisalStatusChange.IanSendMYAppraisalToOverViewManager(Rec."Appraisal No", Rec."Employee No", true, '');
                    end;

                    if (Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::"Supervisor Level"]) then begin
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
            action("Probabtion Extension Letter")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                var
                    RecRef: RecordRef;
                    TempBlob: Codeunit "Temp Blob";
                    outStreamReport: OutStream;
                    inStreamReport: InStream;
                begin
                    //TESTFIELD("Probation Extended",TRUE);
                    Rec.TestField("Probation Recomended Action", Rec."Probation Recomended Action"::"Extend Probation");
                    SelectedOption := StrMenu(Text00001, 3, 'How do you wish to proceed?');
                    if SelectedOption = 2 then begin
                        Rec.Reset();
                        Rec.SetRange("Appraisal No", Rec."Appraisal No");
                        Rec.SetRange("Employee No", Rec."Employee No");
                        REPORT.Run(Report::"Probation Extension", true, false, Rec);
                    end;

                    if SelectedOption = 1 then begin
                        AppraisalHeader.Reset();
                        AppraisalHeader.SetRange("Appraisal No", Rec."Appraisal No");
                        AppraisalHeader.SetRange("Employee No", Rec."Employee No");
                        if AppraisalHeader.FindFirst() then begin
                            RecRef.GetTable(AppraisalHeader);
                            TempBlob.CreateOutStream(outStreamReport);
                            TempBlob.CreateInStream(inStreamReport);
                            Clear(ProbationExtension);
                            ProbationExtension.SetTableView(AppraisalHeader);
                            REPORT.SaveAs(REPORT::"Probation Extension", AppraisalHeader."Appraisal No", ReportFormat::Pdf, outStreamReport, RecRef);
                            Recipient.add(Employee."Company E-Mail");
                            subject := 'Probation Extension';
                            Body := 'Hello ' + Format(Rec."Employee Name") +
                                  '<br> Below is an attached probation extension letter ' +
                                  '<br> If any other clarification is needed, kindly contact HR ' +
                                  '<br> Regards';
                            UserSetup.Reset();
                            UserSetup.SetRange("Is HR Admin", true);
                            if UserSetup.FindSet then begin
                                repeat
                                    Recipient.Add(UserSetup."E-Mail");
                                until UserSetup.Next = 0;
                            end;
                            IansoftFactory.IanSendEmailWithSingleAttachement(Recipient, Subject, Body, Subject, AttachmentType::PDF, inStreamReport);
                        end;

                        if SelectedOption = 3 then
                            exit;
                    end;
                End;
            }
            action("Probabtion Confirmation Letter")
            {
                Image = "Report";
                Promoted = true;
                Caption = 'Probation Confirmation Letter';
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                var
                    RecRef: RecordRef;
                    TempBlob: Codeunit "Temp Blob";
                    outStreamReport: OutStream;
                    inStreamReport: InStream;
                    Outs: OutStream;
                    fref: FieldRef;
                    CCRecepient: List of [Text];
                    BCCRecepient: List of [Text];
                    EmailMessage: Codeunit "Email Message";
                    mail: Codeunit Email;
                begin
                    if not (Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::Closed]) then
                        Error('Appraisal must be closed');
                    Rec.TestField("Probation Recomended Action", Rec."Probation Recomended Action"::Confirm);
                    SelectedOption := StrMenu(Text00001, 3, 'How do you wish to proceed?');
                    if SelectedOption = 2 then begin
                        Rec.Reset();
                        Rec.SetRange("Appraisal No", Rec."Appraisal No");
                        Rec.SetRange("Employee No", Rec."Employee No");
                        REPORT.Run(Report::"Probation Confirmation Letter", true, false, Rec);
                    end;

                    if SelectedOption = 1 then begin
                        // SMTPMailSetup.Get;
                        // Employee.Get(Rec."Employee No");
                        // AttachementFilePaths.Get;
                        // AttachementFilePaths.TestField();
                        AppraisalHeader.Reset();
                        AppraisalHeader.SetRange("Appraisal No", Rec."Appraisal No");
                        AppraisalHeader.SetRange("Employee No", Rec."Employee No");
                        if AppraisalHeader.FindFirst() then begin
                            // RecRef.GetTable(AppraisalHeader);
                            // TempBlob.CreateOutStream(outStreamReport);
                            // TempBlob.CreateInStream(inStreamReport);
                            // Clear(ProbationExtension);
                            // ProbationExtension.SetTableView(AppraisalHeader);

                            //REPORT.SaveAs(REPORT::"Probation Confirmation Letter", AppraisalHeader."Appraisal No", ReportFormat::Pdf, outStreamReport, RecRef);
                            Clear(Recipient);
                            Clear(CCRecepient);
                            subject := 'Probation Confirmation';
                            Employee.Get(rec."Employee No");
                            Recipient.add(Employee."Company E-Mail");
                            Body := 'Dear ' + Format(Employee."First Name") + ',<br><br>I hope this email finds you well.<br><br>' +
                            'Following the completion of your Probation period, we are pleased to inform you that you have been confirmed to your post of ' +
                             Format(Employee."Job Description") + '<br><br>' +
                            'Attached please find the end of probation confirmation document.<br><br>' +
                            'Please signify your acceptance by signing the attached letter and submitting a copy to HR by close of business tomorrow.' +
                            '<br><br>We look forward to your valuable contributions and wish you the best in your new post.<br><br>' +
                            'Regards,<br>Human Resource Department.';
                            UserSetup.Reset();
                            UserSetup.SetRange("Perfomance Management", true);
                            if UserSetup.FindSet then begin
                                repeat
                                    CCRecepient.Add(UserSetup."E-Mail");
                                until UserSetup.Next = 0;
                            end;
                            EmailMessage.Create(Recipient, subject, Body,true, CCRecepient, BCCRecepient);
                            TempBlob.CreateOutStream(Outs);
                            RecRef.Open(Database::"Appraisal Header");
                            fref := RecRef.field(1);
                            fref.setrange(Rec."Appraisal No");
                            fref := RecRef.field(2);
                            fref.setrange(Rec."Employee No");
                            Report.SaveAs(Report::"Probation Confirmation Letter", '', ReportFormat::Pdf, Outs, RecRef);
                            TempBlob.CreateInStream(inStreamReport);
                            EmailMessage.AddAttachment('Probation Confirmation Letter.pdf', 'pdf', inStreamReport);
                            mail.Send(EmailMessage);
                            RecRef.Close;
                            //IansoftFactory.IanSendEmailWithSingleAttachement(Recipient, Subject, Body, Subject, AttachmentType::PDF, inStreamReport);
                        end;
                    end;

                    if SelectedOption = 3 then
                        exit;
                end;
            }
            action("Nullify Appraisal")
            {
                Image = Close;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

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
        ProbationExtension: Report "Probation Extension";
        FileName: Text;
        SenderName: Text;
        SenderAddress: Text;
        Recipient: list of [Text];
        subject: Text;
        Body: Text;
        Employee: Record Employee;
        ProbationConfirmationLetter: Report "Probation Confirmation Letter";
        HrAppraisalManagement: Codeunit "Hr Appraisal Management";
        IsPageEditable: Boolean;
        UserSetup: Record "User Setup";
        AttachmentType: Option PDF,Excel,Word;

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

        if Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::"Agreement Level"] then begin
            SendBackToLineVisible := true;
        end;

        if Rec."EY Appraisal Status" in [Rec."EY Appraisal Status"::Closed] then begin
            TrainingVisible := true;
            ActionVisible := true;
        end;

        IsPageEditable := false;
    end;
}

