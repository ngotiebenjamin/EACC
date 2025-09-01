codeunit 52203428 "Appraisal Status Change"
{

    trigger OnRun()
    begin
    end;

    var
        UserSetup: Record "User Setup";
        HRNotificationHandler: Codeunit "HR Notification Handler";
        EmployeesHR: Record Employee;
        GlobalFunctions: Codeunit IanSoftFactory;
        HrAppraisalManagement: Codeunit "Hr Appraisal Management";
        IanSoftFactory: Codeunit IanSoftFactory;

    local procedure "*******************Goal Setting***************"()
    begin
    end;

    //[Scope('Personalization')]
    procedure IanSendGoalSettingForApproval(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        EmployeeAppraisalKRAs: Record "Employee Appraisal KRAs";
        Employee: Record Employee;
        EmployeeAppraisalCompetence: Record "Employee Appraisal Competence";
        EmployeeAppraisalBehaviour: Record "Employee Appraisal Behaviour";
        AreasofFurtherDevelopment: Record "Areas of Further Development";
        HumanResourcesSetup: Record "Human Resources Setup";
        Deadline: Date;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            IanCheckCalenderDates(AppraisalHeader, true, false, false, IanSoftFactory.IanIsWebServiceUser(UserId));
            IanOnBeforeSendAppraisalToSupervisor(AppraisalHeader, false, false);
            AppraisalHeader."Goal Setting Status" := AppraisalHeader."Goal Setting Status"::"Supervisor Level";
            AppraisalHeader."Objective Submition" := CreateDateTime(Today, Time);
            if AppraisalHeader.Modify(true) then begin
                if SendEmail then begin
                    EmployeeAppraisalKRAs.Reset();
                    EmployeeAppraisalKRAs.SetRange("Employee No", EmployeeNo);
                    EmployeeAppraisalKRAs.SetRange("Appraisal No", AppraisalNo);
                    EmployeeAppraisalKRAs.SetRange(Applicable, true);
                    if EmployeeAppraisalKRAs.FindSet then begin
                        repeat
                            EmployeeAppraisalKRAs.CalcFields("Total Weigth");
                            if EmployeeAppraisalKRAs."Total Weigth" <> EmployeeAppraisalKRAs."Maximum Weight" then
                                Error('Total KPI weight should be %1 for kra [%2]', EmployeeAppraisalKRAs."Maximum Weight", EmployeeAppraisalKRAs.KRA);
                        until EmployeeAppraisalKRAs.Next = 0;
                    end;
                    EmployeeAppraisalCompetence.Reset();
                    EmployeeAppraisalCompetence.SetRange("Appraisal Code", AppraisalNo);
                    EmployeeAppraisalCompetence.SetRange("Employee Code", EmployeeNo);
                    if EmployeeAppraisalCompetence.FindSet then begin
                        repeat
                            EmployeeAppraisalCompetence.CalcFields("Total Weigth");
                            if EmployeeAppraisalCompetence."Total Weigth" <> EmployeeAppraisalCompetence."Maximum Weigth" then
                                Error('Total competence weight should be %1', EmployeeAppraisalCompetence."Maximum Weigth");
                        until EmployeeAppraisalCompetence.Next = 0;
                    end;
                    EmployeeAppraisalBehaviour.Reset();
                    EmployeeAppraisalBehaviour.SetRange("Appraisal Code", AppraisalNo);
                    if EmployeeAppraisalBehaviour.FindSet then begin
                        repeat
                            EmployeeAppraisalBehaviour.TestField(Weight);
                        until EmployeeAppraisalBehaviour.Next = 0;
                    end;
                    EmployeeAppraisalKRAs.Reset();
                    EmployeeAppraisalKRAs.SetRange("Appraisal No", AppraisalNo);
                    EmployeeAppraisalKRAs.SetRange("Employee No", EmployeeNo);
                    EmployeeAppraisalKRAs.SetFilter(KRA, '<>%1', '');
                    if not EmployeeAppraisalKRAs.FindFirst() then
                        Error('You cannot submit blank objectives');
                    HumanResourcesSetup.Get;
                    Deadline := (CalcDate(HumanResourcesSetup."Sup One Target Setting Period", DT2Date(AppraisalHeader."Objective Submition")));
                    if Employee.Get(AppraisalHeader."Supervisor No") then begin
                        HRNotificationHandler.SendTargetsApprovalRequest(AppraisalHeader."Appraisal No", AppraisalHeader."Supervisor Name", AppraisalHeader."Appraisal Period", AppraisalHeader."Employee Name", Employee."Company E-Mail", 'https://hrcentral.integrity.go.ke/', AppraisalHeader."Goal Setting End Date");
                        // Recepient.Add(Employee."Company E-Mail");
                        // Subject := 'Goal Setting Approval';
                        // Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Employee Name") +
                        //       ' has sent their appraisal goal setting for approval. <br>Kindly follow the Link below to approve: <br>' +
                        //       Format(ApprovalURL) + ' <br>';
                        // if Deadline <> 0D then
                        //     Body += 'Please note that the deadline for this approval is ' + IanSoftFactory.FormatDateWithOrdinal(Deadline) + '. <br><br>';
                        // Body += IanSoftFactory.GetHRMailFooter(true);
                        // GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                    if Employee.Get(AppraisalHeader."Employee No") then begin
                        HRNotificationHandler.SendTargetsSubmissionNotification(AppraisalHeader."Appraisal No", AppraisalHeader."Employee Name", AppraisalHeader."Appraisal Period", AppraisalHeader."Supervisor Name", Employee."Company E-Mail", 'https://hrcentral.integrity.go.ke/');
                        // Recepient.Add(Employee."Company E-Mail");
                        // if AppraisalHeader."Is Long Term" then
                        //     Subject := 'Annual objective Setting Approval';
                        // if AppraisalHeader."Is Short Term" then
                        //     Subject := 'Short term Setting Approval';
                        // if AppraisalHeader."Is Perfomance Improvement" then
                        //     Subject := 'Goal Setting Approval';
                        // if AppraisalHeader."New Employee" then
                        //     Subject := 'Probation objective Setting Approval';
                        // Body := 'Dear ' + Format(AppraisalHeader."Employee Name") +
                        //       '<br> You have successfully submited your objective setting to ' + Format(AppraisalHeader."Supervisor Name") +
                        //       ' for approval <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        // GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;

    end;

    //[Scope('Personalization')]
    procedure IanSendGoalSettingBackToAppraisee(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text; RejectionComments: Text): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        RejectionComment: Text;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            IanCheckCalenderDates(AppraisalHeader, true, false, false, IanSoftFactory.IanIsWebServiceUser(UserId));
            AppraisalHeader."Goal Setting Status" := AppraisalHeader."Goal Setting Status"::New;
            AppraisalHeader."Supervisor Rejection Comments" := RejectionComments;
            if AppraisalHeader.Modify(true) then begin
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Employee No") then begin
                        case AppraisalHeader."Goal Setting Status" of
                            AppraisalHeader."Goal Setting Status"::New:
                                RejectionComment := AppraisalHeader."GS Supervisor One Comments";
                            AppraisalHeader."Goal Setting Status"::"Supervisor Level":
                                RejectionComment := AppraisalHeader."GS Supervisor Two Comments";
                        end;
                        HRNotificationHandler.SendTargetsDeclinedNotification(AppraisalHeader."Appraisal No", AppraisalHeader."Employee Name", AppraisalHeader."Appraisal Period", AppraisalHeader."Supervisor Name", RejectionComment, EmployeesHR."Company E-Mail", 'https://hrcentral.integrity.go.ke/');
                        // Recepient.Add(EmployeesHR."Company E-Mail");
                        // ;
                        // Subject := 'Goal Setting Rejection';
                        // Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor Name") +
                        //       ' has sent back your appraisal goal setting for correction. Their correction comments are as follows :<br>' +
                        //       Format(RejectionComments) + ' <br>Kindly follow the Link below to ammend: <br>' +
                        //       Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        // GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    local Procedure SupervisorTwoAvailable(AppraisalHeader: Record "Appraisal Header"): Boolean
    begin
        if AppraisalHeader."Supervisor Two" <> '' then
            exit(true)
        else
            exit(false);
    end;

    //[Scope('Personalization')]
    procedure IanSendGoalSettingToOverview(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        HumanResourcesSetup: Record "Human Resources Setup";
        Deadline: Date;
        ApprovalComment: Text;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            IanCheckCalenderDates(AppraisalHeader, true, false, false, IanSoftFactory.IanIsWebServiceUser(UserId));
            if not SupervisorTwoAvailable(AppraisalHeader) then begin
                IanApproveGoalSetting(AppraisalNo, EmployeeNo, SendEmail);
                exit;
            end;
            AppraisalHeader."Goal Setting Status" := AppraisalHeader."Goal Setting Status"::"Supervisor Two";
            AppraisalHeader."Objective Line Approval" := CreateDateTime(Today, Time);
            if AppraisalHeader.Modify(true) then begin
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Supervisor Two") then begin
                        HRNotificationHandler.SendTargetsApprovalRequest(AppraisalHeader."Appraisal No", AppraisalHeader."Supervisor[2] Name", AppraisalHeader."Appraisal Period", AppraisalHeader."Employee Name", EmployeesHR."Company E-Mail", 'https://hrcentral.integrity.go.ke/', AppraisalHeader."Goal Setting End Date");
                        // Recepient.Add(EmployeesHR."Company E-Mail");
                        // HumanResourcesSetup.Get;
                        // Deadline := (CalcDate(HumanResourcesSetup."Sup Two Target Setting Period", DT2Date(AppraisalHeader."Objective Line Approval")));
                        // Subject := 'Goal Setting Approval';
                        // Body := 'Dear ' + Format(AppraisalHeader."Supervisor[2] Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor Name") +
                        //       ' has sent appraisal goal setting belonging to ' + Format(AppraisalHeader."Employee Name") + ' for further approval. <br>Kindly follow the Link below to approve: <br>' +
                        //       Format(ApprovalURL) + ' <br><br>';
                        // if Deadline <> 0D then
                        //     Body += 'Please note that the deadline for this approval is ' + IanSoftFactory.FormatDateWithOrdinal(Deadline) + '. <br><br>';
                        // Body += IanSoftFactory.GetHRMailFooter(true);
                        // GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                    if EmployeesHR.Get(AppraisalHeader."Employee No") then begin
                        case AppraisalHeader."Goal Setting Status" of
                            AppraisalHeader."Goal Setting Status"::"Supervisor Level":
                                ApprovalComment := AppraisalHeader."GS Supervisor One Comments";
                            AppraisalHeader."Goal Setting Status"::"Supervisor Two":
                                ApprovalComment := AppraisalHeader."GS Supervisor Two Comments";
                        end;
                        HRNotificationHandler.SendAppraisalApprovedNotification(AppraisalHeader."Appraisal No", AppraisalHeader."Employee Name", AppraisalHeader."Appraisal Period", AppraisalHeader."Supervisor Name", ApprovalComment, EmployeesHR."Company E-Mail", 'https://hrcentral.integrity.go.ke/');
                        // Recepient.Add(EmployeesHR."Company E-Mail");
                        // Subject := 'Goal Setting Approval';
                        // Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor Name") +
                        //       ' has approved appraisal goal setting and sent it for further approval.' +
                        //       ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        // GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendGoalSettingBackToLineManager(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text; RejectionComments: Text): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        RejectionComment: Text;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            IanCheckCalenderDates(AppraisalHeader, true, false, false, IanSoftFactory.IanIsWebServiceUser(UserId));
            AppraisalHeader."Goal Setting Status" := AppraisalHeader."Goal Setting Status"::"Supervisor Level";
            AppraisalHeader."SupersorTwo Rejection Comments" := RejectionComments;
            if AppraisalHeader.Modify(true) then begin
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Supervisor No") then begin
                        case AppraisalHeader."Goal Setting Status" of
                            AppraisalHeader."Goal Setting Status"::New:
                                RejectionComment := AppraisalHeader."GS Supervisor One Comments";
                            AppraisalHeader."Goal Setting Status"::"Supervisor Level":
                                RejectionComment := AppraisalHeader."GS Supervisor Two Comments";
                        end;
                        HRNotificationHandler.SendTargetsDeclinedNotification(AppraisalHeader."Appraisal No", AppraisalHeader."Employee Name", AppraisalHeader."Appraisal Period", AppraisalHeader."Supervisor[2] Name", RejectionComment, EmployeesHR."Company E-Mail", 'https://hrcentral.integrity.go.ke/');
                        // Recepient.Add(EmployeesHR."Company E-Mail");
                        // Subject := 'Goal Setting Rejection';
                        // Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor[2] Name") +
                        //       ' has sent back appraisal goal setting assesment belonging to ' + Format(AppraisalHeader."Employee Name") + ' correction. Their correction comments are as follows :<br>' +
                        //       Format(RejectionComments) + ' <br>Kindly follow the Link below to ammend: <br>' +
                        //       Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        // GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanApproveGoalSetting(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        AppraisalCalendar: Record "Appraisal Calender";
        MidYearAvailable: Boolean;
        SupervisorName: Text;
        ApprovalComment: Text;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            IanCheckCalenderDates(AppraisalHeader, true, false, false, IanSoftFactory.IanIsWebServiceUser(UserId));
            AppraisalCalendar.Get(AppraisalHeader."Appraisal Period");
            if AppraisalCalendar."Appraisal Frequency" = AppraisalCalendar."Appraisal Frequency"::Annually then
                MidYearAvailable := false
            else
                MidYearAvailable := true;
            AppraisalHeader."Goal Setting Status" := AppraisalHeader."Goal Setting Status"::Approved;
            // if not AppraisalHeader."Is Short Term" then begin
            if MidYearAvailable then begin
                AppraisalHeader."MY Appraisal Status" := AppraisalHeader."MY Appraisal Status"::"Appraisee Level"
            end else begin
                AppraisalHeader."EY Appraisal Status" := AppraisalHeader."EY Appraisal Status"::"Appraisee Level";
                AppraisalHeader."MY Appraisal Status" := AppraisalHeader."MY Appraisal Status"::Closed;
            end;
            if AppraisalHeader."New Employee" then begin
                AppraisalHeader."MY Appraisal Status" := AppraisalHeader."MY Appraisal Status"::Closed;
                AppraisalHeader."EY Appraisal Status" := AppraisalHeader."EY Appraisal Status"::"Appraisee Level";
            end;
            AppraisalHeader."Objective SupersorTwo Approval" := CreateDateTime(Today, Time);
            if AppraisalHeader.Modify(true) then begin
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Employee No") then begin
                        case AppraisalHeader."Goal Setting Status" of
                            AppraisalHeader."Goal Setting Status"::"Supervisor Level":
                                ApprovalComment := AppraisalHeader."GS Supervisor One Comments";
                            AppraisalHeader."Goal Setting Status"::"Supervisor Two":
                                ApprovalComment := AppraisalHeader."GS Supervisor Two Comments";
                        end;
                        HRNotificationHandler.SendAppraisalApprovedNotification(AppraisalHeader."Appraisal No", AppraisalHeader."Employee Name", AppraisalHeader."Appraisal Period", AppraisalHeader."Supervisor Name", ApprovalComment, EmployeesHR."Company E-Mail", 'https://hrcentral.integrity.go.ke/');
                        // Recepient.Add(EmployeesHR."Company E-Mail");
                        // if AppraisalHeader."Is Long Term" then
                        //     Subject := 'Annual Objective Setting Approval';
                        // if AppraisalHeader."Is Short Term" then
                        //     Subject := 'Annual Objective Setting Approval';
                        // if AppraisalHeader."New Employee" then
                        //     Subject := 'Probation Objective Setting Approval';
                        // if AppraisalHeader."Is Perfomance Improvement" then
                        //     Subject := 'Perfomance Improvement Objective Setting Approval';
                        // SupervisorName := Format(AppraisalHeader."Supervisor[2] Name");
                        // if SupervisorName = '' then
                        //     SupervisorName := Format(AppraisalHeader."Supervisor Name");
                        // Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' + SupervisorName +
                        //       ' has approved your appraisal goal setting for period : ' + Format(AppraisalHeader."Appraisal Period") +
                        //       ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        // GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    local procedure "******************Mid Year Appraisal**********"()
    begin
    end;

    //[Scope('Personalization')]
    procedure IanSendMYAppraisalForApproval(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            IanCheckCalenderDates(AppraisalHeader, false, true, false, IanSoftFactory.IanIsWebServiceUser(UserId));
            IanOnBeforeSendAppraisalToSupervisor(AppraisalHeader, false, false);
            if AppraisalHeader."Is Long Term" then
                if AppraisalHeader."Mid Year Employee Comment" = '' then
                    Error('Mid year overall comment must be captured');
            AppraisalHeader."MY Appraisal Status" := AppraisalHeader."MY Appraisal Status"::"Supervisor Level";
            AppraisalHeader."Mid Year Submition" := CreateDateTime(Today, Time);
            if AppraisalHeader.Modify(true) then begin
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Supervisor No") then begin

                        Recepient.Add(EmployeesHR."Company E-Mail");


                        Subject := 'Mid Year Appraisal Approval';
                        Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Employee Name") +
                              ' has sent their Mid Year appraisal for approval. <br>Kindly follow the Link below to approve: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendMYAppraisaBackToAppraisee(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text; RejectionComments: Text): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            IanCheckCalenderDates(AppraisalHeader, false, true, false, IanSoftFactory.IanIsWebServiceUser(UserId));
            AppraisalHeader."MY Appraisal Status" := AppraisalHeader."MY Appraisal Status"::"Appraisee Level";
            AppraisalHeader."Supervisor Rejection Comments" := RejectionComments;
            if AppraisalHeader.Modify(true) then begin
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Employee No") then begin

                        Recepient.Add(EmployeesHR."Company E-Mail");


                        Subject := 'Appraisal Rejection';
                        Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor Name") +
                              ' has sent back your Mid Year appraisal for correction. Their correction comments are as follows :<br>' +
                              Format(RejectionComments) + ' <br>Kindly follow the Link below to ammend: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendMYAppraisalToOverViewManager(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            AppraisalHeader.TestField("SupervisorOne MidYear Comments");
            IanCheckCalenderDates(AppraisalHeader, false, true, false, IanSoftFactory.IanIsWebServiceUser(UserId));
            IanOnBeforeSendAppraisalToSupervisor(AppraisalHeader, false, true);
            if not SupervisorTwoAvailable(AppraisalHeader) then begin
                IanApproveMYAppraisal(AppraisalNo, EmployeeNo, SendEmail, ApprovalURL);
                exit;
            end;
            AppraisalHeader."MY Appraisal Status" := AppraisalHeader."MY Appraisal Status"::"Supervisor Two";
            AppraisalHeader."Mid Year Line Approval" := CreateDateTime(Today, Time);
            if AppraisalHeader.Modify(true) then begin
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Supervisor Two") then begin

                        Recepient.Add(EmployeesHR."Company E-Mail");


                        Subject := 'Mid Year Appraisal Approval';
                        Body := 'Dear ' + Format(AppraisalHeader."Supervisor[2] Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor Name") +
                              ' has sent Mid Year appraisal for ' + Format(AppraisalHeader."Employee Name") + ' for further assesment. <br>Kindly follow the Link below to approve: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendMYAppraisaBackLineManager(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text; RejectionComments: Text): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            IanCheckCalenderDates(AppraisalHeader, false, true, false, IanSoftFactory.IanIsWebServiceUser(UserId));
            AppraisalHeader."MY Appraisal Status" := AppraisalHeader."MY Appraisal Status"::"Supervisor Level";
            AppraisalHeader."SupersorTwo Rejection Comments" := RejectionComments;
            if AppraisalHeader.Modify(true) then begin
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Supervisor No") then begin

                        Recepient.Add(EmployeesHR."Company E-Mail");


                        Subject := 'Appraisal Rejection';
                        Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor[2] Name") +
                              ' has sent back Mid Year appraisal for ' + Format(AppraisalHeader."Employee Name") + ' for further assesment. Their correction comments are as follows :<br>' +
                              Format(RejectionComments) + ' <br>Kindly follow the Link below to ammend: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendMYAppraisaBackLineManagerFromAgreement(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text; RejectionComments: Text): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            IanCheckCalenderDates(AppraisalHeader, false, true, false, IanSoftFactory.IanIsWebServiceUser(UserId));
            AppraisalHeader."MY Appraisal Status" := AppraisalHeader."MY Appraisal Status"::"Supervisor Level";
            if AppraisalHeader.Modify(true) then begin
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Supervisor No") then begin

                        Recepient.Add(EmployeesHR."Company E-Mail");


                        Subject := 'Appraisal Agreement';
                        Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Employee Name") +
                              ' has sent back their Mid Year appraisal from agreement <br>Kindly follow the Link below for further action: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendMYAppraisalToAgreement(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text; RejectionComments: Text): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        EmployeeAppraisalKPIs: Record "Employee Appraisal KPIs";
        EmployeeAppraisalBehaviour: Record "Employee Appraisal Behaviour";
        AgreementLevel: Enum "Agreement Scale";
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            IanCheckCalenderDates(AppraisalHeader, false, true, false, IanSoftFactory.IanIsWebServiceUser(UserId));
            IanOnBeforeSendAppraisalToSupervisor(AppraisalHeader, false, false);
            AppraisalHeader."MY Appraisal Status" := AppraisalHeader."MY Appraisal Status"::"Agreement Level";
            if AppraisalHeader.Modify(true) then begin
                // EmployeeAppraisalKPIs.Reset();
                // EmployeeAppraisalKPIs.SetRange("Appraisal No", AppraisalHeader."Appraisal No");
                // EmployeeAppraisalKPIs.SetRange("Employee No", AppraisalHeader."Employee No");
                // if EmployeeAppraisalKPIs.FindSet then begin
                //     repeat
                //         EmployeeAppraisalKPIs."Mid Year Agreement" := true;
                //         EmployeeAppraisalKPIs.Modify(true);
                //     until EmployeeAppraisalKPIs.Next = 0;
                // end;
                // EmployeeAppraisalBehaviour.Reset();
                // EmployeeAppraisalBehaviour.SetRange("Appraisal Code", AppraisalHeader."Appraisal No");
                // EmployeeAppraisalBehaviour.SetRange("Employee No", AppraisalHeader."Employee No");
                // if EmployeeAppraisalBehaviour.FindSet then begin
                //     repeat
                //         EmployeeAppraisalBehaviour."Mid Year Agreement" := EmployeeAppraisalBehaviour."Mid Year Agreement":: ;
                //         EmployeeAppraisalBehaviour.Modify(true);
                //     until EmployeeAppraisalBehaviour.Next = 0;
                // end;
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Employee No") then begin

                        Recepient.Add(EmployeesHR."Company E-Mail");


                        Subject := 'Appraisal Agreement';
                        Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor Name") +
                              ' has sent your appraisal to agreement stage  for your action. <br>Kindly note that the objectives are marked as ' + format(AgreementLevel::Entirely) + ' by default ' +
                              ' <br>Kindly follow the Link below to action: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanApproveMYAppraisal(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        IsFailing: Boolean;
        HumanResourcesSetup: Record "Human Resources Setup";
        RatingInt: Integer;
        PassMarkInt: Integer;
        AppraisalRatings: Record "Appraisal Ratings";
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            IanCheckCalenderDates(AppraisalHeader, false, true, false, IanSoftFactory.IanIsWebServiceUser(UserId));
            AppraisalHeader."MY Appraisal Status" := AppraisalHeader."MY Appraisal Status"::Closed;
            AppraisalHeader."EY Appraisal Status" := AppraisalHeader."EY Appraisal Status"::"Appraisee Level";
            AppraisalHeader."Mid Year Supersor Two Approval" := CreateDateTime(Today, Time);
            if AppraisalHeader.Modify(true) then begin
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Employee No") then begin

                        Recepient.Add(EmployeesHR."Company E-Mail");


                        Subject := 'Mid Year Appraisal Approval';

                        HumanResourcesSetup.Get;
                        AppraisalRatings.Reset();
                        AppraisalRatings.SetRange(Rating, HumanResourcesSetup."One Point Eligibility");
                        if AppraisalRatings.FindFirst() then
                            PassMarkInt := AppraisalRatings."Line No";

                        AppraisalRatings.Reset();
                        AppraisalRatings.SetRange("Rating Description", AppraisalHeader."Mid Year Overrall rating");
                        if AppraisalRatings.FindFirst() then
                            RatingInt := AppraisalRatings."Line No";

                        if PassMarkInt < RatingInt then
                            IsFailing := true
                        else
                            IsFailing := false;

                        if not IsFailing then
                            Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor[2] Name") +
                                  ' has approved your Mid Year appraisal for period : ' + Format(AppraisalHeader."Appraisal Period") +
                                  ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards'
                        else
                            Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' +
                                  ' Your rating at Mid- year has fallen short of expectation at ' + AppraisalHeader."Mid Year Overrall rating" +
                                  '. This is below the expected performance standards.' +
                                  ' <br><br>This is a caution. Your performance in the noted areas will need more effort in the next 6 months to avoid moving to a PIP.' +
                                  ' Work together with  your line manager to ensure that the scores move up to required expectations. ' +
                                  ' <br><br>HR Department is available in case of any support you would require in improving your performance.' +
                                  ' <br><br>Regards' +
                                  ' <br>Human Resources Department';
                        GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    local procedure "*****************End Year Appraisal************"()
    begin
    end;

    //[Scope('Personalization')]
    procedure IanSendEYAppraisalForApproval(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        HumanResourcesSetup: Record "Human Resources Setup";
        Deadline: Date;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            IanCheckCalenderDates(AppraisalHeader, false, false, true, IanSoftFactory.IanIsWebServiceUser(UserId));
            IanOnBeforeSendAppraisalToSupervisor(AppraisalHeader, false, false);
            if AppraisalHeader."Is Long Term" then
                if AppraisalHeader."End Year Employee Comment" = '' then
                    Error('End year overall comment must be captured');
            AppraisalHeader."EY Appraisal Status" := AppraisalHeader."EY Appraisal Status"::"Supervisor Level";
            AppraisalHeader."End Year Submition" := CreateDateTime(Today, Time);
            if AppraisalHeader.Modify(true) then begin
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Supervisor No") then begin

                        Recepient.Add(EmployeesHR."Company E-Mail");


                        if AppraisalHeader."New Employee" then begin
                            Subject := 'Probation Appraisal';
                            Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Employee Name") +
                                ' has sent their probation appraisal for approval. <br>Kindly follow the Link below to approve: <br>' +
                                Format(ApprovalURL) + ' <br>';
                        end;
                        if AppraisalHeader."Is Perfomance Improvement" then begin
                            Subject := 'Perfomance Improvement Appraisal';
                            Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Employee Name") +
                                ' has sent their Perfomance appraisal for approval. <br>Kindly follow the Link below to approve: <br>' +
                                Format(ApprovalURL) + ' <br><br>';
                        end;
                        if AppraisalHeader."Is Short Term" then begin
                            Subject := 'Short term appraisal';
                            Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Employee Name") +
                                ' has sent their short term appraisal for approval. <br>' +
                                Format(ApprovalURL) + ' <br>';

                        end;
                        if AppraisalHeader."Is Long Term" then begin
                            Subject := 'End Year Appraisal Approval';
                            Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Employee Name") +
                                  ' has sent their End Year appraisal for approval. <br>Kindly follow the Link below to approve: <br>' +
                                  Format(ApprovalURL) + '<br>';
                            HumanResourcesSetup.Get;
                            Deadline := (CalcDate(HumanResourcesSetup."Sup One Appraisal Period", DT2Date(AppraisalHeader."End Year Submition")));
                            if Deadline <> 0D then
                                Body += 'Please note that the deadline for this approval is ' + IanSoftFactory.FormatDateWithOrdinal(Deadline) + '. <br><br>';
                        end;
                        Body += IanSoftFactory.GetHRMailFooter(true);
                        GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                    if EmployeesHR.Get(AppraisalHeader."Employee No") then begin

                        Recepient.Add(EmployeesHR."Company E-Mail");


                        if AppraisalHeader."New Employee" then begin
                            Subject := 'Probation Appraisal';
                            Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' +
                                ' You have successfully submitted your appraisal to ' + Format(AppraisalHeader."Supervisor Name") +
                                ' for assesment <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        end;
                        if AppraisalHeader."Is Perfomance Improvement" then begin
                            Subject := 'Perfomance Improvement Appraisal';
                            Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' +
                                ' You have successfully submitted your perfomance improvement appraisal to ' + Format(AppraisalHeader."Supervisor Name") +
                                ' for assesment <br>';
                        end;
                        if AppraisalHeader."Is Short Term" then begin
                            Subject := 'Short term appraisal';
                            Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' +
                                ' You have successfully submitted your appraisal to ' + Format(AppraisalHeader."Supervisor Name") +
                                ' for assesment <br>';
                        end;
                        if AppraisalHeader."Is Long Term" then begin
                            Subject := 'End Year Appraisal Approval';
                            Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' +
                                  ' You have successfully submitted your appraisal to ' + Format(AppraisalHeader."Supervisor Name") +
                                  ' for assesment <br>';
                            HumanResourcesSetup.Get;
                            Deadline := (CalcDate(HumanResourcesSetup."Sup One Appraisal Period", DT2Date(AppraisalHeader."End Year Submition")));
                            if Deadline <> 0D then
                                Body += 'Please note that the deadline for this approval is ' + IanSoftFactory.FormatDateWithOrdinal(Deadline) + '. <br><br>';
                        end;
                        Body += IanSoftFactory.GetHRMailFooter(true);
                        GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendEYAppraisaBackToAppraisee(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text; RejectionComments: Text): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            IanCheckCalenderDates(AppraisalHeader, false, false, true, IanSoftFactory.IanIsWebServiceUser(UserId));
            AppraisalHeader."EY Appraisal Status" := AppraisalHeader."EY Appraisal Status"::"Appraisee Level";
            AppraisalHeader."Supervisor Rejection Comments" := RejectionComments;
            if AppraisalHeader.Modify(true) then begin
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Employee No") then begin

                        Recepient.Add(EmployeesHR."Company E-Mail");


                        Subject := 'Appraisal Rejection';
                        if AppraisalHeader."New Employee" then
                            Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor Name") +
                                  ' has sent back your probation appraisal for correction. Their correction comments are as follows :<br>' +
                                  Format(RejectionComments) + ' <br>Kindly follow the Link below to ammend: <br>' +
                                  Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        if AppraisalHeader."Is Perfomance Improvement" then
                            Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor Name") +
                                  ' has sent back your perfomance improvement appraisal for correction. Their correction comments are as follows :<br>' +
                                  Format(RejectionComments) + ' <br>Kindly follow the Link below to ammend: <br>' +
                                  Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        if AppraisalHeader."Is Short Term" then
                            Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor Name") +
                                  ' has sent back your short term appraisal for correction. Their correction comments are as follows :<br>' +
                                  Format(RejectionComments) + ' <br>Kindly follow the Link below to ammend: <br>' +
                                  Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        if AppraisalHeader."Is Long Term" then
                            Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor Name") +
                                  ' has sent back your End Year appraisal for correction. Their correction comments are as follows :<br>' +
                                  Format(RejectionComments) + ' <br>Kindly follow the Link below to ammend: <br>' +
                                  Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendEYAppraisalToOverview(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            IanCheckCalenderDates(AppraisalHeader, false, false, true, IanSoftFactory.IanIsWebServiceUser(UserId));

            IanOnBeforeSendAppraisalToSupervisor(AppraisalHeader, false, false);
            if AppraisalHeader."New Employee" then begin
                if AppraisalHeader."Probation Recomended Action" in [AppraisalHeader."Probation Recomended Action"::" "] then
                    Error('You have to specify a recommended action');
            end;
            if AppraisalHeader."Is Long Term" or AppraisalHeader."Is Short Term" then
                IanOnBeforeSendAppraisalToSupervisor(AppraisalHeader, false, true);
            if not SupervisorTwoAvailable(AppraisalHeader) then begin
                IanApproveEYAppraisal(AppraisalNo, EmployeeNo, SendEmail, ApprovalURL);
                exit;
            end;
            AppraisalHeader."EY Appraisal Status" := AppraisalHeader."EY Appraisal Status"::"Supervisor Two";
            AppraisalHeader."End Year Line Approval" := CreateDateTime(Today, Time);
            AppraisalHeader.TestField("Supervisor Overall Comments");
            if AppraisalHeader.Modify(true) then begin
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Supervisor Two") then begin

                        Recepient.Add(EmployeesHR."Company E-Mail");


                        if AppraisalHeader."New Employee" then begin
                            Subject := 'Probation Appraisal';
                            Body := 'Dear ' + Format(AppraisalHeader."Supervisor[2] Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor Name") +
                                ' has sent probation appraisal for ' + Format(AppraisalHeader."Employee Name") + ' for further assesment. <br>Kindly follow the Link below to approve: <br>' +
                                Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        end;
                        if AppraisalHeader."Is Perfomance Improvement" then begin
                            Subject := 'Perfomance Improvement Appraisal';
                            Body := 'Dear ' + Format(AppraisalHeader."Supervisor[2] Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor Name") +
                                ' has sent perfomance improvement appraisal for ' + Format(AppraisalHeader."Employee Name") + ' for further assesment. <br>Kindly follow the Link below to approve: <br>' +
                                Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        end;
                        if AppraisalHeader."Is Short Term" then begin
                            Subject := 'Short term appraisal';
                            Body := 'Dear ' + Format(AppraisalHeader."Supervisor[2] Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor Name") +
                                ' has sent short term appraisal for ' + Format(AppraisalHeader."Employee Name") + ' for further assesment. <br>Kindly follow the Link below to approve: <br>' +
                                Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        end;
                        if AppraisalHeader."Is Long Term" then begin
                            Subject := 'End Year Appraisal Approval';
                            Body := 'Dear ' + Format(AppraisalHeader."Supervisor[2] Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor Name") +
                                  ' has sent End Year appraisal for ' + Format(AppraisalHeader."Employee Name") + ' for further assesment. <br>Kindly follow the Link below to approve: <br>' +
                                  Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        end;
                        GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendEYAppraisaBackToLineManager(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text; RejectionComments: Text): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            IanCheckCalenderDates(AppraisalHeader, false, false, true, IanSoftFactory.IanIsWebServiceUser(UserId));
            if not (AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::"Agreement Level"]) then begin
                AppraisalHeader."EY Appraisal Status" := AppraisalHeader."EY Appraisal Status"::"Supervisor Level";
                AppraisalHeader."SupersorTwo Rejection Comments" := RejectionComments;
                if AppraisalHeader.Modify(true) then begin
                    if SendEmail then begin
                        if EmployeesHR.Get(AppraisalHeader."Supervisor No") then begin

                            Recepient.Add(EmployeesHR."Company E-Mail");


                            Subject := 'Appraisal Rejection';
                            if AppraisalHeader."New Employee" then
                                Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor[2] Name") +
                                      ' has sent back probation appraisal for ' + Format(AppraisalHeader."Employee Name") + '. Their correction comments are as follows :<br>' +
                                      Format(RejectionComments) + ' <br>Kindly follow the Link below to ammend: <br>' +
                                      Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                            if AppraisalHeader."Is Perfomance Improvement" then
                                Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor[2] Name") +
                                      ' has sent back perfomance improvement appraisal for ' + Format(AppraisalHeader."Employee Name") + '. Their correction comments are as follows :<br>' +
                                      Format(RejectionComments) + ' <br>Kindly follow the Link below to ammend: <br>' +
                                      Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                            if AppraisalHeader."Is Short Term" then
                                Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor[2] Name") +
                                      ' has sent back short term appraisal for ' + Format(AppraisalHeader."Employee Name") + '. Their correction comments are as follows :<br>' +
                                      Format(RejectionComments) + ' <br>Kindly follow the Link below to ammend: <br>' +
                                      Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                            if AppraisalHeader."Is Long Term" then
                                Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor[2] Name") +
                                    ' has sent back end year appraisal for ' + Format(AppraisalHeader."Employee Name") + '. Their correction comments are as follows :<br>' +
                                    Format(RejectionComments) + ' <br>Kindly follow the Link below to ammend: <br>' +
                                    Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                            GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                        end;
                    end;
                end;
            end;
            if AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::"Agreement Level"] then begin
                AppraisalHeader."EY Appraisal Status" := AppraisalHeader."EY Appraisal Status"::"Supervisor Level";
                AppraisalHeader."SupersorTwo Rejection Comments" := RejectionComments;
                if AppraisalHeader.Modify(true) then begin
                    if SendEmail then begin
                        if EmployeesHR.Get(AppraisalHeader."Supervisor No") then begin

                            Recepient.Add(EmployeesHR."Company E-Mail");


                            Subject := 'Appraisal Agreement';
                            if AppraisalHeader."New Employee" then
                                Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor[2] Name") +
                                      ' has sent back probation appraisal for ' + Format(AppraisalHeader."Employee Name") + '. Their correction comments are as follows :<br>' +
                                      Format(RejectionComments) + ' <br>Kindly follow the Link below to ammend: <br>' +
                                      Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                            if AppraisalHeader."Is Perfomance Improvement" then
                                Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Employee Name") +
                                      ' has sent back perfomance improvement appraisal with agreement remarks. ' +
                                      ' <br>Kindly follow the Link below to send it to overview manager for approval: <br>' +
                                      Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                            if AppraisalHeader."Is Short Term" then
                                Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Employee Name") +
                                      ' has sent back their annual appraisal with agreement remarks. ' +
                                      ' <br>Kindly follow the Link below to send it to overview manager for approval: <br>' +
                                      Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                            if AppraisalHeader."Is Long Term" then
                                Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Employee Name") +
                                      ' has sent back their annual appraisal with agreement remarks. ' +
                                      ' <br>Kindly follow the Link below to send it to overview manager for approval: <br>' +
                                      Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                            GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                        end;
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendEYAppraisalToAgreementLevel(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        AgreementLevel: Enum "Agreement Scale";
        EmployeeAppraisalKPIs: Record "Employee Appraisal KPIs";
        EmployeeAppraisalBehaviour: Record "Employee Appraisal Behaviour";
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            IanCheckCalenderDates(AppraisalHeader, false, false, true, IanSoftFactory.IanIsWebServiceUser(UserId));
            IanOnBeforeSendAppraisalToSupervisor(AppraisalHeader, false, false);
            AppraisalHeader."EY Appraisal Status" := AppraisalHeader."EY Appraisal Status"::"Agreement Level";
            AppraisalHeader."EY Submission for Agreement" := CurrentDateTime();
            if AppraisalHeader.Modify(true) then begin
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Employee No") then begin

                        Recepient.Add(EmployeesHR."Company E-Mail");

                        Subject := 'End Year Appraisal Agreement';
                        Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor Name") +
                              ' has sent your End Year appraisal for period : ' + Format(AppraisalHeader."Appraisal Period") +
                              ' to agreement level;<br> Please avail yourself as soon as possible to complete this process.' +
                              '<br> Please note that the objectives are marked as ' + format(AgreementLevel::Entirely) + ' by default ' +
                              '<br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanApproveEYAppraisal(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        EmployeeAppraisalKRAs: Record "Employee Appraisal KRAs";
        AppraisalCalender, AppraisalCalender2 : Record "Appraisal Calender";
        AppraisalCalenderCopy: Record "Appraisal Calender";
        SupervisorName: Text;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            IanCheckCalenderDates(AppraisalHeader, false, false, true, IanSoftFactory.IanIsWebServiceUser(UserId));
            if AppraisalHeader."New Employee" then begin
                if AppraisalHeader."Probation Recomended Action" in [AppraisalHeader."Probation Recomended Action"::" "] then
                    Error('You have to specify a recommended action');
            end;
            AppraisalHeader."EY Appraisal Status" := AppraisalHeader."EY Appraisal Status"::Closed;
            AppraisalHeader."End Year Supersor Two Approval" := CreateDateTime(Today, Time);
            if not SupervisorTwoAvailable(AppraisalHeader) then begin
                AppraisalHeader."Supervisor Two Comments" := AppraisalHeader."Supervisor Overall Comments";
                AppraisalHeader."Supervisor Two" := AppraisalHeader."Supervisor No";
            end;
            AppraisalHeader.TestField("Supervisor Two Comments");
            if AppraisalHeader.Modify(true) then begin
                SupervisorName := AppraisalHeader."Supervisor[2] Name";
                if SupervisorName = '' then
                    SupervisorName := AppraisalHeader."Supervisor Name";
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Employee No") then begin

                        Recepient.Add(EmployeesHR."Company E-Mail");

                        if AppraisalHeader."Is Long Term" then begin
                            Subject := 'End Year Appraisal Approval';

                            Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' + SupervisorName +
                                  ' has approved your End Year appraisal for period : ' + Format(AppraisalHeader."Appraisal Period") +
                                  ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        end;
                        if AppraisalHeader."Is Short Term" then begin
                            Subject := ' Appraisal Approval';
                            Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' + SupervisorName +
                                  ' has approved your short term appraisal for period : ' + Format(AppraisalHeader."Appraisal Period") +
                                  ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        end;
                        if AppraisalHeader."New Employee" then begin
                            Subject := ' Appraisal Approval';
                            Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' +
                                  ' Please note that your probation review has been completed : ' +
                                  ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        end;
                        if AppraisalHeader."Is Perfomance Improvement" then begin
                            Subject := ' Appraisal Approval';
                            Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' +
                                  ' Please note that your perfomance improvement review has been completed : ' +
                                  ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        end;
                        GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
            if AppraisalHeader."Is Long Term" then begin
                if AppraisalHeader."Recomended Action" in [AppraisalHeader."Recomended Action"::"Perfomance Improvement"] then begin
                    HrAppraisalManagement.IanGeneerateEntriesForPIP(AppraisalHeader);
                end else begin
                    AppraisalCalender2.Get(AppraisalHeader."Appraisal Period");
                    AppraisalCalender.Reset();
                    AppraisalCalender.SetRange("Previous Calender", AppraisalCalender2."Calendar Description");
                    if AppraisalCalender.FindFirst() then
                        HrAppraisalManagement.IanGeneerateEntriesForNextPeriod(AppraisalHeader, AppraisalCalender)
                    else
                        Error(AppraisalCalender.GetFilters);
                end;
            end;
            EmployeesHR.Get(AppraisalHeader."Employee No");
            if AppraisalHeader."Is Short Term" and EmployeesHR."Long Term" then begin
                AppraisalCalender.Reset();
                AppraisalCalender.SetRange("Calendar Code", AppraisalHeader."Appraisal Period");
                if AppraisalCalender.FindFirst() then begin
                    AppraisalCalenderCopy.Reset();
                    AppraisalCalenderCopy.SetRange("Previous Calender", AppraisalCalender."Calendar Description");
                    if AppraisalCalenderCopy.FindFirst() then
                        HrAppraisalManagement.IanGeneerateEntriesForNextPeriod(AppraisalHeader, AppraisalCalenderCopy);
                end;
            end;
            if AppraisalHeader."Is Perfomance Improvement" then
                if AppraisalHeader."PIP Recomended Action" in [AppraisalHeader."PIP Recomended Action"::"Extend PIP"] then
                    HrAppraisalManagement.IanGeneerateEntriesForPIP(AppraisalHeader);
            if AppraisalHeader."Is Perfomance Improvement" then
                if AppraisalHeader."PIP Recomended Action" in [AppraisalHeader."PIP Recomended Action"::"End PIP"] then
                    HrAppraisalManagement.IanGenerateShortTermAppraisalForNewEmployees(AppraisalHeader);
            if AppraisalHeader."New Employee" then
                HrAppraisalManagement.IanActionEmployeeOnProbation(AppraisalHeader);
        end;
    end;

    local procedure "***********Events*************"()
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeSendAppraisalToSupervisor(var AppraisalHeader: Record "Appraisal Header"; IsToAgreement: Boolean; IsToOverview: Boolean)
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Appraisal Status Change", 'IanOnBeforeSendAppraisalToSupervisor', '', false, false)]
    local procedure IanCheckNeededFieldsBeforeSendingToSupervisor(var AppraisalHeader: Record "Appraisal Header"; IsToAgreement: Boolean; IsToOverview: Boolean)
    var
        EmployeeAppraisalKRAs: Record "Employee Appraisal KRAs";
        EmployeeAppraisalKPIs: Record "Employee Appraisal KPIs";
        EmployeeAppraisalCompetence: Record "Employee Appraisal Competence";
        EmployeeAppraisalBehaviour: Record "Employee Appraisal Behaviour";
        HumanResourcesSetup: Record "Human Resources Setup";
    begin
        if AppraisalHeader."New Employee" then begin
            if AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::"Appraisee Level"] then begin
                EmployeeAppraisalKPIs.Reset();
                EmployeeAppraisalKPIs.SetRange("Appraisal No", AppraisalHeader."Appraisal No");
                EmployeeAppraisalKPIs.SetRange("Employee No", AppraisalHeader."Employee No");
                EmployeeAppraisalKPIs.SetRange(Objective, '<>%1', '');
                if EmployeeAppraisalKPIs.FindSet then begin
                    repeat
                        EmployeeAppraisalKPIs.CalcFields(Applicable);
                        if EmployeeAppraisalKPIs.Applicable = false then begin
                            EmployeeAppraisalKPIs.TestField("Appraisee Self Rating");
                            EmployeeAppraisalKPIs.TestField("Employee Comments");
                        end;
                    until EmployeeAppraisalKPIs.Next = 0;
                end;
            end;
        end;


        if AppraisalHeader."Goal Setting Status" in [AppraisalHeader."Goal Setting Status"::New] then begin
            EmployeeAppraisalKRAs.Reset();
            EmployeeAppraisalKRAs.SetRange("Appraisal No", AppraisalHeader."Appraisal No");
            EmployeeAppraisalKRAs.SetRange("Employee No", AppraisalHeader."Employee No");
            EmployeeAppraisalKRAs.SetRange(Applicable, true);
            if EmployeeAppraisalKRAs.FindSet then begin
                HumanResourcesSetup.Get;
                if AppraisalHeader."New Employee" then begin
                    EmployeeAppraisalKRAs.CalcSums("Maximum Weight");
                    if EmployeeAppraisalKRAs."Maximum Weight" <> HumanResourcesSetup."KRA Percentage" then
                        Error('KRA weights should add upto %1', HumanResourcesSetup."KRA Percentage")
                    else
                        if EmployeeAppraisalKRAs."Maximum Weight" = 0 then
                            Error('You have not set your objectives');
                end;
                if AppraisalHeader."Is Short Term" or AppraisalHeader."Is Long Term" then begin
                    EmployeeAppraisalKRAs.CalcSums("Maximum Weight");
                    if EmployeeAppraisalKRAs."Maximum Weight" <> HumanResourcesSetup."KRA Percentage" then
                        Error('KRA weights should add upto %1', HumanResourcesSetup."KRA Percentage")
                    else
                        if EmployeeAppraisalKRAs."Maximum Weight" = 0 then
                            Error('You have not set your objectives');
                end;
            end;
        end;

        if AppraisalHeader."Is Short Term" then begin
            if AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::"Appraisee Level"] then begin
                EmployeeAppraisalKPIs.Reset();
                EmployeeAppraisalKPIs.SetRange("Appraisal No", AppraisalHeader."Appraisal No");
                EmployeeAppraisalKPIs.SetRange("Employee No", AppraisalHeader."Employee No");
                if EmployeeAppraisalKPIs.FindSet then begin
                    repeat

                        EmployeeAppraisalKPIs.CalcFields(Applicable);
                        if EmployeeAppraisalKPIs.Applicable = false then begin
                            if EmployeeAppraisalKPIs."Appraisee Self Rating" = '' then
                                Error('Assesment must have a value for KPI [%1]', EmployeeAppraisalKPIs.Objective);
                            if EmployeeAppraisalKPIs."Employee Comments" = '' then
                                Error('Comment must have a value for KPI [%1]', EmployeeAppraisalKPIs.Objective);
                        end;
                    until EmployeeAppraisalKPIs.Next = 0;
                end;
            end;
        end;

        if AppraisalHeader."New Employee" then begin
            if AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::"Appraisee Level"] then begin
                EmployeeAppraisalKPIs.Reset();
                EmployeeAppraisalKPIs.SetRange("Appraisal No", AppraisalHeader."Appraisal No");
                EmployeeAppraisalKPIs.SetRange("Employee No", AppraisalHeader."Employee No");
                EmployeeAppraisalKPIs.SetFilter(Objective, '<>%1', '');
                if EmployeeAppraisalKPIs.FindSet then begin
                    repeat
                        EmployeeAppraisalKPIs.CalcFields(Applicable);
                        if EmployeeAppraisalKPIs.Applicable = false then begin
                            if EmployeeAppraisalKPIs."Appraisee Self Rating" = '' then
                                Error('Assesment must have a value for KPI [%1]', EmployeeAppraisalKPIs.Objective);
                            if EmployeeAppraisalKPIs."Employee Comments" = '' then
                                Error('Comments must have a value for KPI [%1]', EmployeeAppraisalKPIs.Objective);
                        end;
                    until EmployeeAppraisalKPIs.Next = 0;
                end;

                EmployeeAppraisalBehaviour.Reset();
                EmployeeAppraisalBehaviour.SetRange("Appraisal Code", AppraisalHeader."Appraisal No");
                EmployeeAppraisalBehaviour.SetRange("Employee No", AppraisalHeader."Employee No");
                EmployeeAppraisalBehaviour.SetFilter("Behaviour Name", '<>%1', '');
                if EmployeeAppraisalBehaviour.FindSet then begin
                    repeat
                        if EmployeeAppraisalBehaviour."Self Rating" = '' then
                            Error('Assesment must have a value for behaviour [%1]', EmployeeAppraisalBehaviour."Behaviour Name");
                    // if EmployeeAppraisalBehaviour."Appraisee Remark" = '' then
                    //     Error('Comments must have a value for behaviour [%1]', EmployeeAppraisalBehaviour."Behaviour Name");
                    until EmployeeAppraisalBehaviour.Next = 0;
                end;
            end;
            if AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::"Supervisor Level"] then begin
                EmployeeAppraisalKPIs.Reset();
                EmployeeAppraisalKPIs.SetRange("Appraisal No", AppraisalHeader."Appraisal No");
                EmployeeAppraisalKPIs.SetRange("Employee No", AppraisalHeader."Employee No");
                if EmployeeAppraisalKPIs.FindSet then begin
                    repeat
                        EmployeeAppraisalKPIs.CalcFields(Applicable);
                        if EmployeeAppraisalKPIs.Applicable = false then begin
                            if EmployeeAppraisalKPIs."Appraiser Rating" = '' then
                                Error('Assesment must have a value for KPI [%1]', EmployeeAppraisalKPIs.Objective);
                            if EmployeeAppraisalKPIs."End Year Supervisor Comments" = '' then
                                Error('C must have a value for KPI [%1]', EmployeeAppraisalKPIs.Objective);
                            if EmployeeAppraisalKPIs."End Year Supervisor Comments" = '' then
                                Error('Supervisor comments must have a value for KPI %1', EmployeeAppraisalKPIs.Objective);
                        end;
                    until EmployeeAppraisalKPIs.Next = 0;
                end;
            end;
        end;

        if AppraisalHeader."Is Short Term" then begin
            if AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::"Appraisee Level"] then begin
                EmployeeAppraisalKPIs.Reset();
                EmployeeAppraisalKPIs.SetRange("Appraisal No", AppraisalHeader."Appraisal No");
                EmployeeAppraisalKPIs.SetRange("Employee No", AppraisalHeader."Employee No");
                EmployeeAppraisalKPIs.SetFilter(Objective, '<>%1', '');
                if EmployeeAppraisalKPIs.FindSet then begin
                    repeat
                        EmployeeAppraisalKPIs.CalcFields(Applicable);
                        if EmployeeAppraisalKPIs.Applicable = false then begin
                            if EmployeeAppraisalKPIs."Appraisee Self Rating" = '' then
                                Error('Assesment must have a value for KPI [%1]', EmployeeAppraisalKPIs.Objective);
                            if EmployeeAppraisalKPIs."Employee Comments" = '' then
                                Error('Comments must have a value for KPI [%1]', EmployeeAppraisalKPIs.Objective);
                        end;
                    until EmployeeAppraisalKPIs.Next = 0;
                end;

                EmployeeAppraisalBehaviour.Reset();
                EmployeeAppraisalBehaviour.SetRange("Appraisal Code", AppraisalHeader."Appraisal No");
                EmployeeAppraisalBehaviour.SetRange("Employee No", AppraisalHeader."Employee No");
                EmployeeAppraisalBehaviour.SetFilter("Behaviour Name", '<>%1', '');
                if EmployeeAppraisalBehaviour.FindSet then begin
                    repeat
                        if EmployeeAppraisalBehaviour."Self Rating" = '' then
                            Error('Assesment must have a value for behaviour [%1]', EmployeeAppraisalBehaviour."Behaviour Name");
                    // if EmployeeAppraisalBehaviour."Appraisee Remark" = '' then
                    //     Error('Comments must have a value for behaviour [%1]', EmployeeAppraisalBehaviour."Behaviour Name");
                    until EmployeeAppraisalBehaviour.Next = 0;
                end;
            end;
        end;


        if AppraisalHeader."Is Long Term" then begin
            if AppraisalHeader."MY Appraisal Status" in [AppraisalHeader."MY Appraisal Status"::"Appraisee Level"] then begin
                EmployeeAppraisalKPIs.Reset();
                EmployeeAppraisalKPIs.SetRange("Appraisal No", AppraisalHeader."Appraisal No");
                EmployeeAppraisalKPIs.SetRange("Employee No", AppraisalHeader."Employee No");
                EmployeeAppraisalKPIs.SetFilter(Objective, '<>%1', '');
                if EmployeeAppraisalKPIs.FindSet then begin
                    repeat
                        EmployeeAppraisalKPIs.CalcFields(Applicable);
                        if EmployeeAppraisalKPIs.Applicable = false then begin
                            if EmployeeAppraisalKPIs."Mid Year Appraisee Assesment" = '' then
                                Error('Assesment must have a value for KRA [%1] KPI [%2]', IanGetKRA(EmployeeAppraisalKPIs."KRA Line No",
                                      EmployeeAppraisalKPIs."Appraisal No", EmployeeAppraisalKPIs."Employee No"), EmployeeAppraisalKPIs.Objective);
                            if EmployeeAppraisalKPIs."Mid Year Appraisee Comments" = ' ' then
                                Error('Comment must have a value for KRA [%1] KPI [%2]', IanGetKRA(EmployeeAppraisalKPIs."KRA Line No",
                                      EmployeeAppraisalKPIs."Appraisal No", EmployeeAppraisalKPIs."Employee No"), EmployeeAppraisalKPIs.Objective);
                            // if IsToOverview then
                            //     EmployeeAppraisalKPIs.TestField("Mid Year Agreement", true);
                        end;
                    until EmployeeAppraisalKPIs.Next = 0;
                end;
                EmployeeAppraisalBehaviour.Reset();
                EmployeeAppraisalBehaviour.SetRange("Appraisal Code", AppraisalHeader."Appraisal No");
                EmployeeAppraisalBehaviour.SetRange("Employee No", AppraisalHeader."Employee No");
                EmployeeAppraisalBehaviour.SetFilter("Behaviour Name", '<>%1', '');
                if EmployeeAppraisalBehaviour.FindSet then begin
                    repeat
                        if EmployeeAppraisalBehaviour."Mid Year Employee Rating" = '' then
                            Error('Assesment must have a value for competence [%1] behaviour [%2]', EmployeeAppraisalBehaviour."Behaviour Name");
                        if EmployeeAppraisalBehaviour."Mid Year Employee Comments" = '' then
                            Error('Comments must have a value for competence [%1] behaviour [%2]', EmployeeAppraisalBehaviour."Behaviour Name");
                    // if IsToOverview then
                    //     EmployeeAppraisalBehaviour.TestField("Mid Year Agreement", true);
                    until EmployeeAppraisalBehaviour.Next = 0;
                end;
            end;
            if AppraisalHeader."MY Appraisal Status" in [AppraisalHeader."MY Appraisal Status"::"Supervisor Level"] then begin
                EmployeeAppraisalKPIs.Reset();
                EmployeeAppraisalKPIs.SetRange("Appraisal No", AppraisalHeader."Appraisal No");
                EmployeeAppraisalKPIs.SetRange("Employee No", AppraisalHeader."Employee No");
                EmployeeAppraisalKPIs.SetFilter(Objective, '<>%1', '');
                if EmployeeAppraisalKPIs.FindSet then begin
                    repeat
                        EmployeeAppraisalKPIs.CalcFields(Applicable);
                        if EmployeeAppraisalKPIs.Applicable = false then begin
                            if EmployeeAppraisalKPIs."Mid Year Supervisor Assesment" = '' then
                                Error('Assesment must have a value for KRA [%1] KPI [%2]', IanGetKRA(EmployeeAppraisalKPIs."KRA Line No",
                                      EmployeeAppraisalKPIs."Appraisal No", EmployeeAppraisalKPIs."Employee No"), EmployeeAppraisalKPIs.Objective);
                            if EmployeeAppraisalKPIs."Mid Year Supervisor Comments" = ' ' then
                                Error('Comment must have a value for KRA [%1] KPI [%2]', IanGetKRA(EmployeeAppraisalKPIs."KRA Line No",
                                      EmployeeAppraisalKPIs."Appraisal No", EmployeeAppraisalKPIs."Employee No"), EmployeeAppraisalKPIs.Objective);
                            // if IsToOverview then
                            //     EmployeeAppraisalKPIs.TestField("Mid Year Agreement", true);
                        end;
                    until EmployeeAppraisalKPIs.Next = 0;
                end;
                EmployeeAppraisalBehaviour.Reset();
                EmployeeAppraisalBehaviour.SetRange("Appraisal Code", AppraisalHeader."Appraisal No");
                EmployeeAppraisalBehaviour.SetRange("Employee No", AppraisalHeader."Employee No");
                EmployeeAppraisalBehaviour.SetFilter("Behaviour Name", '<>%1', '');
                if EmployeeAppraisalBehaviour.FindSet then begin
                    repeat
                        EmployeeAppraisalBehaviour.TestField("Mid Year Supervisor Rating");
                        //if IsToOverview then
                        // if not EmployeeAppraisalBehaviour."Mid Year Agreement" then
                        //     Error('The employee has disagreed on Behaviour [%1]', EmployeeAppraisalBehaviour."Behaviour Name");
                        EmployeeAppraisalBehaviour.TestField("Mid Year Supervisor Comments");
                    until EmployeeAppraisalBehaviour.Next = 0;
                end;
            end;
            if AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::"Supervisor Level"] then begin
                EmployeeAppraisalKPIs.Reset();
                EmployeeAppraisalKPIs.SetRange("Appraisal No", AppraisalHeader."Appraisal No");
                EmployeeAppraisalKPIs.SetRange("Employee No", AppraisalHeader."Employee No");
                EmployeeAppraisalKPIs.SetFilter(Objective, '<>%1', '');
                if EmployeeAppraisalKPIs.FindSet then begin
                    repeat
                        EmployeeAppraisalKPIs.CalcFields(Applicable);
                        if EmployeeAppraisalKPIs.Applicable = false then begin
                            if EmployeeAppraisalKPIs."Appraiser Rating" = '' then
                                Error('Assesment must have a value forKRA [%1] KPI [%2]', IanGetKRA(EmployeeAppraisalKPIs."KRA Line No",
                                      EmployeeAppraisalKPIs."Appraisal No", EmployeeAppraisalKPIs."Employee No"), EmployeeAppraisalKPIs.Objective);
                            if EmployeeAppraisalKPIs."End Year Supervisor Comments" = ' ' then
                                Error('Comment must have a value forKRA [%1] KPI [%2]', IanGetKRA(EmployeeAppraisalKPIs."KRA Line No",
                                      EmployeeAppraisalKPIs."Appraisal No", EmployeeAppraisalKPIs."Employee No"), EmployeeAppraisalKPIs.Objective);
                            // if IsToOverview then
                            //     if not EmployeeAppraisalKPIs.Agree then
                            //         Error('The employee has disagreed on KPI [%1]', EmployeeAppraisalKPIs.Objective);
                        end;
                    until EmployeeAppraisalKPIs.Next = 0;
                end;
                EmployeeAppraisalBehaviour.Reset();
                EmployeeAppraisalBehaviour.SetRange("Appraisal Code", AppraisalHeader."Appraisal No");
                EmployeeAppraisalBehaviour.SetRange("Employee No", AppraisalHeader."Employee No");
                EmployeeAppraisalBehaviour.SetFilter("Behaviour Name", '<>%1', '');
                if EmployeeAppraisalBehaviour.FindSet then begin
                    repeat
                        if EmployeeAppraisalBehaviour."Appraiser Rating" = '' then
                            Error('Assesment must have a value for competence [%1] behaviour [%2]', EmployeeAppraisalBehaviour."Behaviour Name");
                    // if IsToOverview then
                    //     if not EmployeeAppraisalBehaviour.Agree then
                    //         Error('The employee has disagreed on Behaviour [%1]', EmployeeAppraisalBehaviour."Behaviour Name");
                    // if EmployeeAppraisalBehaviour."Overall Remarks" = '' then
                    //     Error('Supervisor remark must have a value');
                    until EmployeeAppraisalBehaviour.Next = 0;
                end;
            end;


            if AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::"Appraisee Level"] then begin
                EmployeeAppraisalKPIs.Reset();
                EmployeeAppraisalKPIs.SetRange("Appraisal No", AppraisalHeader."Appraisal No");
                EmployeeAppraisalKPIs.SetRange("Employee No", AppraisalHeader."Employee No");
                EmployeeAppraisalKPIs.SetFilter(Objective, '<>%1', '');
                if EmployeeAppraisalKPIs.FindSet then begin
                    repeat
                        EmployeeAppraisalKPIs.CalcFields(Applicable);
                        if EmployeeAppraisalKPIs.Applicable = false then begin
                            if EmployeeAppraisalKPIs."Appraisee Self Rating" = '' then
                                Error('Assesment must have a value for KRA [%1] KPI [%2]', IanGetKRA(EmployeeAppraisalKPIs."KRA Line No",
                                      EmployeeAppraisalKPIs."Appraisal No", EmployeeAppraisalKPIs."Employee No"), EmployeeAppraisalKPIs.Objective);
                            if EmployeeAppraisalKPIs."Employee Comments" = '' then
                                Error('Comment must have a value for KRA [%1] KPI [%2]', IanGetKRA(EmployeeAppraisalKPIs."KRA Line No",
                                      EmployeeAppraisalKPIs."Appraisal No", EmployeeAppraisalKPIs."Employee No"), EmployeeAppraisalKPIs.Objective);
                        end;
                    until EmployeeAppraisalKPIs.Next = 0;
                end;

                EmployeeAppraisalBehaviour.Reset();
                EmployeeAppraisalBehaviour.SetRange("Appraisal Code", AppraisalHeader."Appraisal No");
                EmployeeAppraisalBehaviour.SetRange("Employee No", AppraisalHeader."Employee No");
                EmployeeAppraisalBehaviour.SetFilter("Behaviour Name", '<>%1', '');
                if EmployeeAppraisalBehaviour.FindSet then begin
                    repeat
                        if EmployeeAppraisalBehaviour."Self Rating" = '' then
                            Error('Assesment must have a value for behaviour [%1]', EmployeeAppraisalBehaviour."Behaviour Name");
                    // if EmployeeAppraisalBehaviour."Appraisee Remark" = '' then
                    //     Error('Comments must have a value for behaviour [%1]', EmployeeAppraisalBehaviour."Behaviour Name");
                    until EmployeeAppraisalBehaviour.Next = 0;
                end;
            end;

            if AppraisalHeader."MY Appraisal Status" in [AppraisalHeader."MY Appraisal Status"::"Appraisee Level"] then begin
                EmployeeAppraisalKPIs.Reset();
                EmployeeAppraisalKPIs.SetRange("Appraisal No", AppraisalHeader."Appraisal No");
                EmployeeAppraisalKPIs.SetRange("Employee No", AppraisalHeader."Employee No");
                EmployeeAppraisalKPIs.SetFilter(Objective, '<>%1', '');
                if EmployeeAppraisalKPIs.FindSet then begin
                    repeat
                        EmployeeAppraisalKPIs.CalcFields(Applicable);
                        if EmployeeAppraisalKPIs.Applicable = false then begin
                            if EmployeeAppraisalKPIs."Mid Year Appraisee Assesment" = '' then
                                Error('Assesment must have a value for KPI [%1]', EmployeeAppraisalKPIs.Objective);
                            if EmployeeAppraisalKPIs."Mid Year Appraisee Comments" = '' then
                                Error('Comments must have a value for KPI [%1]', EmployeeAppraisalKPIs.Objective);
                        end;
                    until EmployeeAppraisalKPIs.Next = 0;
                end;
            end;

            if AppraisalHeader."MY Appraisal Status" in [AppraisalHeader."MY Appraisal Status"::"Supervisor Level"] then begin
                EmployeeAppraisalKPIs.Reset();
                EmployeeAppraisalKPIs.SetRange("Appraisal No", AppraisalHeader."Appraisal No");
                EmployeeAppraisalKPIs.SetRange("Employee No", AppraisalHeader."Employee No");
                EmployeeAppraisalKPIs.SetFilter(Objective, '<>%1', '');
                if EmployeeAppraisalKPIs.FindSet then begin
                    repeat
                        EmployeeAppraisalKPIs.CalcFields(Applicable);
                        if EmployeeAppraisalKPIs.Applicable = false then begin
                            if EmployeeAppraisalKPIs."Mid Year Supervisor Assesment" = '' then
                                Error('Assesment must have a value for KPI [%1]', EmployeeAppraisalKPIs.Objective);
                            if EmployeeAppraisalKPIs."Mid Year Supervisor Comments" = '' then
                                Error('Comments must have a value for KPI [%1]', EmployeeAppraisalKPIs.Objective);
                        end;
                    until EmployeeAppraisalKPIs.Next = 0;
                end;
            end;
        end;
    end;

    local procedure IanCheckCalenderDates(AppraisalHeader: Record "Appraisal Header"; IsGoalSetting: Boolean; IsMidYear: Boolean; IsEndYear: Boolean; IsWebService: Boolean)
    var
        GoalSettingDeadline: Date;
        MidYearDeadline: Date;
        EndYearDeadline: Date;
        AppraisalCalender: Record "Appraisal Calender";
        Employee: Record Employee;
    begin
        if not IsWebService then
            exit;

        if not AppraisalHeader."Is Long Term" then
            exit;


        if Employee.Get(AppraisalHeader."Employee No") then begin
            if Employee."End of Probation Period" <> 0D then begin
                if CalcDate('6M', Employee."End of Probation Period") < Today then
                    exit;
            end;
        end;

        AppraisalCalender.Reset();
        AppraisalCalender.SetRange("Calendar Description", UpperCase(AppraisalHeader."Appraisal Period"));
        if not AppraisalCalender.FindFirst() then
            exit
        else
            AppraisalCalender.findfirst();


        GoalSettingDeadline := AppraisalCalender."Goal Setting End Date";
        MidYearDeadline := AppraisalCalender."Mid Year Appraisal End Date";
        EndYearDeadline := AppraisalCalender."EY Appraisal End Date";

        if IsGoalSetting then begin
            if not ((AppraisalCalender."Goal Setting Start Date" < Today) and (Today < GoalSettingDeadline)) then
                Error('You can neither submit nor approve objectives after %1, Kindly contact hr for further guidance', GoalSettingDeadline);
        end;


        if IsMidYear then begin
            if not ((AppraisalHeader."MY Start Date" < Today) and (Today < MidYearDeadline)) then
                Error('You can neither submit nor approve mid-year review after %1, Kindly contact hr for further guidance', MidYearDeadline);
        end;


        if IsEndYear then begin
            if not ((AppraisalCalender."EY Appraisal Start Date" < Today) and (Today < EndYearDeadline)) then
                Error('You can only submit or approve end-year review between %1 and %2, Kindly contact hr for further guidance', AppraisalCalender."EY Appraisal Start Date", EndYearDeadline);
        end;
    end;

    local procedure IanGetKRA(KRALineNo: Integer; AppraisalNo: Code[20]; EmployeeNo: Code[20]): Text
    var
        EmployeeAppraisalKRAs: Record "Employee Appraisal KRAs";
    begin
        EmployeeAppraisalKRAs.Reset();
        EmployeeAppraisalKRAs.SetRange("Appraisal No", AppraisalNo);
        EmployeeAppraisalKRAs.SetRange("Employee No", EmployeeNo);
        EmployeeAppraisalKRAs.SetRange("Line No", KRALineNo);
        if EmployeeAppraisalKRAs.FindFirst() then
            exit(EmployeeAppraisalKRAs.KRA);
    end;

    local procedure IanGetCompetence(CompetenceLineNo: Integer; AppraisalNo: Code[20]; EmployeeNo: Code[20]): Text
    var
        EmployeeAppraisalCompetence: Record "Employee Appraisal Competence";
    begin
        EmployeeAppraisalCompetence.Reset();
        EmployeeAppraisalCompetence.SetRange("Appraisal Code", AppraisalNo);
        EmployeeAppraisalCompetence.SetRange("Employee Code", EmployeeNo);
        EmployeeAppraisalCompetence.SetRange("Line No", CompetenceLineNo);
        if EmployeeAppraisalCompetence.FindFirst() then
            exit(EmployeeAppraisalCompetence.Category);
    end;
}

