codeunit 52203471 "Hr Training Management"
{

    trigger OnRun()
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnCloseTrainingCalendar(TrainingCalendar: Record "Training Calender")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeCloseTrainingCalendar(TrainingCalendar: Record "Training Calender")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnAfterCLoseTrainingCalendar(TrainingCalendar: Record "Training Calender")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Hr Training Management", 'IanOnCloseTrainingCalendar', '', false, false)]
    local procedure IanCloseCalendar(TrainingCalendar: Record "Training Calender")
    begin

        IanOnBeforeCloseTrainingCalendar(TrainingCalendar);
        TrainingCalendar.Validate(Closed, true);
        TrainingCalendar."Current Period" := false;
        TrainingCalendar."Closed On" := Today;
        TrainingCalendar."Closed By" := UserId;
        TrainingCalendar.Modify(true);

        IanOnAfterCLoseTrainingCalendar(TrainingCalendar);
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Hr Training Management", 'IanOnAfterCLoseTrainingCalendar', '', false, false)]
    local procedure IanCreateNewPeriod(TrainingCalendar: Record "Training Calender")
    var
        TrainingCalenderVar: Record "Training Calender";
    begin
        TrainingCalenderVar.Init;
        TrainingCalenderVar."Start Date" := CalcDate('1D', TrainingCalendar."End Date");
        TrainingCalenderVar."End Date" := CalcDate('CY', TrainingCalenderVar."Start Date");
        TrainingCalenderVar."Opened by" := UserId;
        TrainingCalenderVar."Opened On" := Today;
        TrainingCalenderVar."Calender Code" := Format(Date2DMY(TrainingCalenderVar."Start Date", 3));
        TrainingCalenderVar."Current Period" := true;
        if TrainingCalenderVar.Insert then
            Message('%1 has been closed and %2 has been opened', TrainingCalendar."Calender Code", TrainingCalenderVar."Calender Code");
    end;

    local procedure IanInsertRejectionComments(TrainingApplication: Record "Training Application"; RejectionComment: Text; Source: Text)
    var
        TrainingRejectionComments: array[2] of Record "Training Rejection Comments";
    begin
        TrainingRejectionComments[1].Init;
        TrainingRejectionComments[2].Reset();
        if TrainingRejectionComments[2].FindLast then
            TrainingRejectionComments[1]."Entry No" := TrainingRejectionComments[2].Count + 1
        else
            TrainingRejectionComments[1]."Entry No" := 1;
        TrainingRejectionComments[1]."Application No" := TrainingApplication."Application No";
        TrainingRejectionComments[1]."Rejection Comment" := RejectionComment;
        TrainingRejectionComments[1].Source := Source;
        TrainingRejectionComments[1].Insert;
    end;

    //[Scope('Personalization')]
    procedure IanRejectTrainingAttendanceHRO(ApplicationNo: Code[20]; RejectionComment: Text; UrLToSend: Text)
    var
        Trainingpplication: Record "Training Application";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        Trainingpplication.Reset();
        Trainingpplication.Get(ApplicationNo);

        Trainingpplication.Status := Trainingpplication.Status::"Supervisor One";
        Trainingpplication."Approval rejection Comments" += RejectionComment;
        Trainingpplication.Modify;

        IanInsertRejectionComments(Trainingpplication, RejectionComment, 'HRO');


        Employee.Get(Trainingpplication."Supervisor One");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Training Recomendation Rejection';
        Body := 'Dear ' + Format(Employee."Last Name") + ' <br><br>' + Format(Trainingpplication."HRO Name") +
              ' has rejected your recomendations on training application belonging to ' + Format(Trainingpplication."Employee Name") +
              '.<br>Their rejction comments are as follows<br>'
              + Format(RejectionComment) + ' <br>Kindly follow the Link below to rectify: <br><a>' +
              Format(UrLToSend) + '</a>  <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanApproveTrainingAttendanceHRO(ApplicationNo: Code[20]; UrLToSend: Text)
    var
        TrainingApplication: Record "Training Application";

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;

        UserSetup: Record "User Setup";
    begin
        TrainingApplication.Reset();
        TrainingApplication.Get(ApplicationNo);

        TrainingApplication.TestField("Recomended Action");
        TrainingApplication.TestField("HRO Comments");

        TrainingApplication.Status := TrainingApplication.Status::Closed;
        TrainingApplication.Modify;



        Employee.Get(TrainingApplication."Employee No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Training Application Closure';
        Body := 'Dear ' + Format(Employee."First Name") + ' <br><br>' + Format(TrainingApplication."HRO Name") +
              ' has closed your training application. The final recommendation is : ' +
              '<br><br>' + Format(TrainingApplication."Recomended Action") +
              '<br>Congratulations on your training completion' +
              '<br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';

        Employee.Reset();
        Employee.Get(TrainingApplication."Supervisor One");
        if Employee."Company E-Mail" <> '' then
            Recepient.Add(Employee."Company E-Mail");
        UserSetup.Reset();
        UserSetup.SetRange("Perfomance Management", true);
        if UserSetup.FindSet then begin
            repeat
                if UserSetup."E-Mail" <> '' then
                    Recepient.Add(UserSetup."E-Mail");
            until UserSetup.Next = 0;
        end;
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanSendInductionForApprovalHRO(ApplicationNo: Code[20]; UrLToSend: Text)
    var
        TrainingApplication: Record "Training Application";

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
        HumanResourcesSetup: Record "Human Resources Setup";
    begin
        TrainingApplication.Reset();
        TrainingApplication.Get(ApplicationNo);
        TrainingApplication.TestField("Recomended Action");
        TrainingApplication.TestField("Supervisor One Comments");
        HumanResourcesSetup.Get;
        TrainingApplication.Validate("HRO No", HumanResourcesSetup."Training HRO");
        TrainingApplication.Status := TrainingApplication.Status::HRO;
        TrainingApplication.Modify;



        Employee.Get(TrainingApplication."HRO No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Training Closure';
        Body := 'Dear ' + Format(Employee."Last Name") + ' <br><br>' + Format(TrainingApplication."Manager Name") +
              ' has sent a training attendance belonging to ' +
              Format(TrainingApplication."Employee Name") + ' for closure.' +
              ' <br>Kindly follow the Link below to send to indicate your comments and close: <br> <a>' +
              Format(UrLToSend) + '</a>  <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    procedure IanApproveTraining(ApplicationNo: Code[20]; UrLToSend: Text)
    var
        TrainingApplication: Record "Training Application";

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        TrainingApplication.Reset();
        TrainingApplication.Get(ApplicationNo);
        // TrainingApplication.TestField("Recomended Action");
        TrainingApplication.TestField("Supervisor One Comments");
        // TrainingApplication.TestField("HRO Comments");
        if TrainingApplication.Status = TrainingApplication.Status::"Supervisor One" then begin
            MoveTrainingAplictaionToHRO(TrainingApplication, UrLToSend);
            exit;
        end;

        TrainingApplication.Status := TrainingApplication.Status::Closed;
        TrainingApplication.Modify;
        NotifyEmployeeOnTrainingApproved(TrainingApplication, UrLToSend);
    end;

    local procedure NotifyEmployeeOnTrainingApproved(TrainingApplication: Record "Training Application"; UrLToSend: Text)
    var
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        Employee: Record Employee;
        CompanyInformation: Record "Company Information";
    begin
        Employee.Get(TrainingApplication."Employee No");
        if Employee."Company E-Mail" <> '' then
            Recepient.Add(Employee."Company E-Mail")
        else
            exit;
            CompanyInformation.Get();
        Subject := 'Training Application  Approved';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>'+
              ' Your training application ' + TrainingApplication."Application No" + ' has been approved. ' +
              '<br>'+ 'Details' + '<br>Training Title: ' + TrainingApplication."Training Title" +
                '<br>Training Category: ' + TrainingApplication."Training Category Name" +
                '<br>Training Type: ' + TrainingApplication."Training Type Name" +
                '<br>Start Date: ' + Format(TrainingApplication."Start Date") +
                '<br>End Date: ' + Format(TrainingApplication."End Date") +
                '<br>Venue: ' + TrainingApplication.Venue +
                '<br>Trainer: ' + TrainingApplication.Trainer +
                //wish them well
                
                CompanyInformation.Name + ' wishes you well as you proceed for your training.' +
              Format(UrLToSend) + '</a>  <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    local procedure MoveTrainingAplictaionToHRO(TrainingApplication: Record "Training Application"; UrLToSend: Text)
    var
        HumanResourcesSetup: Record "Human Resources Setup";

    begin
        TrainingApplication.Status := TrainingApplication.Status::HRO;
        if TrainingApplication."HRO No" = '' then begin
            HumanResourcesSetup.Get;
            HumanResourcesSetup.TestField("Training HRO");
            TrainingApplication.Validate("HRO No", HumanResourcesSetup."Training HRO");
        end;
        TrainingApplication.Modify;
        NotifyHROToApproveTraining(TrainingApplication, UrLToSend);
    end;

    local procedure NotifyHROToApproveTraining(TrainingApplication: Record "Training Application"; UrLToSend: Text)
    var
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        Emp: Record Employee;
    begin
        Emp.Get(TrainingApplication."HRO No");
        if Emp."Company E-Mail" <> '' then
            Recepient.Add(Emp."Company E-Mail")
        else
            exit;
        Subject := 'Training Application  Approval';
        Body := 'Dear ' + Format(Emp."Full Name") + ' <br><br>' + Format(TrainingApplication."Manager Name") +
              ' has sent a training application belonging to ' +
              Format(TrainingApplication."Employee Name") + ' for your approval.' +
              ' <br>Kindly follow the Link below to send to indicate your comments and send it to HR for closure: <br><a>' +
              Format(UrLToSend) + '</a>  <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanSendTrainingForApprovaLineManager(ApplicationNo: Code[20]; UrLToSend: Text)
    var
        TrainingApplication: Record "Training Application";

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
        ESSFiles: Record "ESS Files";
        Attachements: Record Attachements;
        ApprovalsMgmtCust: Codeunit "Approvals Mgmt. Ext";
    begin
        TrainingApplication.Reset();
        TrainingApplication.Get(ApplicationNo);
                                if ApprovalsMgmtCust.CheckTrainingApplicationApprovalsWorkflowEnabled(TrainingApplication) then
                            ApprovalsMgmtCust.OnSendTrainingApplicationForApproval(TrainingApplication);
        //TrainingApplication.Status := TrainingApplication.Status::"Supervisor One";
        // TrainingApplication.Modify;

        // Attachements.Reset();
        // Attachements.SetRange("Document No", ApplicationNo);
        // //Attachements.SetFilter("File path", '<>%1', '');
        // if Attachements.IsEmpty then
        //     Error('You need to attach supporting documents');


        Employee.Get(TrainingApplication."Supervisor One");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Training Attendance Approval';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(TrainingApplication."Employee Name") +
              ' has sent their training attendance for approval. <br>Kindly follow the Link below to send to indicate your comments and send it to HR for closure: <br><a>' +
              Format(UrLToSend) + '</a>  <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanRejectTrainingAttendanceLineManager(ApplicationNo: Code[20]; RejectionComment: Text; UrLToSend: Text)
    var
        Trainingpplication: Record "Training Application";

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        Trainingpplication.Reset();
        Trainingpplication.Get(ApplicationNo);

        Trainingpplication.Status := Trainingpplication.Status::Approved;
        Trainingpplication."SupervisorOne RejectionComment" := RejectionComment;
        Trainingpplication.Modify;

        IanInsertRejectionComments(Trainingpplication, RejectionComment, 'HRO');


        Employee.Get(Trainingpplication."Employee No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Training Attendance Rejection';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(Trainingpplication."Manager Name") +
              ' has rejected your training attendance submission.<br>Their rejction comments are as follows<br>'
              + Format(RejectionComment) + ' <br>Kindly follow the Link below to rectify: <br><a>' +
              Format(UrLToSend) + '</a>  <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanApproveTrainingAttendanceLineManager(ApplicationNo: Code[20]; UrLToSend: Text)
    var
        TrainingApplication: Record "Training Application";

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        TrainingApplication.Reset();
        TrainingApplication.Get(ApplicationNo);

        TrainingApplication.Status := TrainingApplication.Status::HRO;
        TrainingApplication.Modify;



        Employee.Get(TrainingApplication."Employee No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Training Approval';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(TrainingApplication."Manager Name") +
              ' has approved your induction. <br>Kindly follow the Link below to send to the next section: <br><a>' +
              Format(UrLToSend) + ' </a> <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanMakeTrainingApplicationFromNeed(TrainingNeedCode: Code[20]) ApplicationNo: Code[20]
    var
        TrainingNeed: Record "Training Need";
        TrainingApplication: Record "Training Application";
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        Employee: Record Employee;
    begin
        TrainingNeed.Get(TrainingNeedCode);


        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField("Training Application Nos");
        TrainingApplication.Init;
        ApplicationNo := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Training Application Nos", Today, true);
        TrainingApplication."Application No" := ApplicationNo;
        TrainingApplication.Validate("Employee No", TrainingNeed."Employee No");
        TrainingApplication."Date of Application" := Today;
        TrainingApplication."Training Need" := TrainingNeedCode;
        TrainingApplication."Training Need Description" := TrainingNeed.Description;
        TrainingApplication."Training Calender" := TrainingNeed."Appraisal Calender";
        TrainingApplication.Division := TrainingNeed."Global Dimension 1 Code";
        TrainingApplication.CalcFields("Total Cost");
        TrainingApplication."Expected Cost" := TrainingNeed."Total Cost";
        Employee.Get(TrainingNeed."Employee No");
        TrainingApplication."Supervisor One" := Employee."Manager No.";
        TrainingApplication."Manager Name" := Employee."Supervisor One Name";
        
        HumanResourcesSetup.Get;
        Employee.Get(HumanResourcesSetup.HRO);
        TrainingApplication."HRO No" := Employee."No.";
        TrainingApplication."HRO Name" := Employee.FullName();
        if TrainingApplication.Insert then begin
            TrainingNeed.Status := TrainingNeed.Status::Approved;
            TrainingNeed.Modify;
        end;

        exit(ApplicationNo);
    end;

    //[Scope('Personalization')]
    procedure IanMakeTrainingApplicationFromGroup(GroupNoCode: Code[20]; EmpNo: Code[20]) ApplicationNo: Code[20]
    var
        TrainingNeed: Record "Training Need";
        TrainingApplication: Record "Training Application";
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        GroupTrainingHeader: Record "Group Training Header";
        TrainingGroupLines: Record "Training Group Lines";
        CostStagingBreakdown: Record "Cost Staging Breakdown";
        TrainingCostBreakdown: Record "Training Cost Breakdown";
        TrainingStagingGrants: Record "Training Staging Grants";
        TrainingGrants: Record "Training Grants";
        TrainingDuration: Duration;
        TrainingCategory: Record "Training Category";
        TrainingTypes: Record "Training Types";
        TrainingCalender: Record "Training Calender";
    begin
        GroupTrainingHeader.Get(GroupNoCode);
        TrainingGroupLines.Get(GroupNoCode, EmpNo);

        TrainingCalender.Get(GroupTrainingHeader."Training Calender");
        if TrainingCalender.Closed then
            Error('You are trying to apply a training application for a closed period');

        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField("Training Application Nos");
        TrainingApplication.Init;
        ApplicationNo := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Training Application Nos", Today, true);
        TrainingApplication."Application No" := ApplicationNo;
        TrainingApplication.Validate("Employee No", TrainingGroupLines."Employee No");
        TrainingApplication."Date of Application" := Today;
        TrainingApplication."Training Need" := GroupTrainingHeader."Training Need";
        TrainingApplication."Training Calender" := GroupTrainingHeader."Training Calender";
        TrainingGroupLines.CalcFields("Approved Amount");
        TrainingApplication."Expected Cost" := TrainingGroupLines."Approved Amount";
        TrainingCategory.Get(GroupTrainingHeader."Training Category");
        TrainingTypes.Get(GroupTrainingHeader."Training Type");
        TrainingApplication."Training Calender" := GroupTrainingHeader."Training Calender";
        TrainingApplication."Training Category" := GroupTrainingHeader."Training Category";
        TrainingApplication."Training Type" := GroupTrainingHeader."Training Type";
        TrainingApplication."Training Category Name" := TrainingCategory."Category Description";
        TrainingApplication."Training Type Name" := TrainingTypes."Type Description";
        TrainingApplication."Start Date" := GroupTrainingHeader."Expected Start Date";
        TrainingApplication."End Date" := GroupTrainingHeader."Expected End Date";
        TrainingApplication.Trainer := GroupTrainingHeader."Proposed Trainer";
        TrainingApplication.Validate("HRO No", HumanResourcesSetup.HRO);
        TrainingApplication.Status := TrainingApplication.Status::New;
        TrainingApplication."Expected Cost" := TrainingGroupLines."Approved Amount";
        TrainingApplication."Created By" := UserId;
        TrainingApplication."Created On" := Today;
        TrainingApplication.Venue := TrainingGroupLines.Venue;
        TrainingDuration := CreateDateTime(TrainingGroupLines."Expected End Date", 0T) - CreateDateTime(TrainingGroupLines."Expected Start Date", 0T);
        TrainingApplication.Period := Format(TrainingDuration);
        if TrainingApplication.Insert then begin
            TrainingGroupLines.Status := TrainingGroupLines.Status::Applied;
            TrainingGroupLines.Modify;
        end;

        CostStagingBreakdown.Reset();
        CostStagingBreakdown.SetRange("Application No", TrainingGroupLines."Group Training No");
        if CostStagingBreakdown.FindSet then begin
            repeat
                TrainingCostBreakdown.Init;
                TrainingCostBreakdown.TransferFields(CostStagingBreakdown);
                TrainingCostBreakdown."Application No" := ApplicationNo;
                TrainingCostBreakdown.Insert;
            until CostStagingBreakdown.Next = 0;
        end;

        TrainingStagingGrants.Reset();
        TrainingStagingGrants.SetRange("Application No", TrainingGroupLines."Group Training No");
        if TrainingStagingGrants.FindSet then begin
            repeat
                TrainingGrants.Init;
                TrainingGrants.TransferFields(TrainingStagingGrants);
                TrainingGrants."Application No" := ApplicationNo;
                TrainingGrants.Insert;
            until TrainingStagingGrants.Next = 0;
        end;

        exit(ApplicationNo);
    end;

    //[Scope('Personalization')]
    procedure IanMakeTrainingApplicationFromProgram(GroupNoCode: Code[20]; EmpNo: Code[20]) ApplicationNo: Code[20]
    var
        TrainingNeed: Record "Training Need";
        TrainingApplication: Record "Training Application";
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        GroupTrainingHeader: Record "Program Training Header";
        TrainingGroupLines: Record "Program Training Lines";
        CostStagingBreakdown: Record "Cost Staging Breakdown";
        TrainingCostBreakdown: Record "Training Cost Breakdown";
        TrainingStagingGrants: Record "Training Staging Grants";
        TrainingGrants: Record "Training Grants";
        TrainingCategory: Record "Training Category";
        TrainingTypes: Record "Training Types";
        TrainingCalender: Record "Training Calender";
    begin
        GroupTrainingHeader.Get(GroupNoCode);

        TrainingCalender.Get(GroupTrainingHeader."Training Calender");
        if TrainingCalender.Closed then
            Error('You are trying to apply a training application for a closed period');

        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField("Training Application Nos");
        TrainingApplication.Init;
        ApplicationNo := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Training Application Nos", Today, true);
        TrainingApplication."Application No" := ApplicationNo;
        TrainingApplication.Validate("Employee No", GroupTrainingHeader.Requester);
        TrainingApplication."Date of Application" := Today;
        TrainingApplication."Training Need" := GroupTrainingHeader."Training Need";
        TrainingApplication."Training Need Description" := GroupTrainingHeader."Training Need Description";
        TrainingApplication."Training Calender" := GroupTrainingHeader."Training Calender";
        TrainingApplication."Expected Cost" := TrainingGroupLines."Approved Amount";
        TrainingCategory.Get(GroupTrainingHeader."Training Category");
        TrainingTypes.Get(GroupTrainingHeader."Training Type");
        TrainingApplication."Training Calender" := GroupTrainingHeader."Training Calender";
        TrainingApplication."Training Category" := GroupTrainingHeader."Training Category";
        TrainingApplication."Training Type" := GroupTrainingHeader."Training Type";
        TrainingApplication."Training Category Name" := TrainingCategory."Category Description";
        TrainingApplication."Training Type Name" := TrainingTypes."Type Description";
        TrainingApplication."Start Date" := GroupTrainingHeader."Expected Start Date";
        TrainingApplication."End Date" := GroupTrainingHeader."Expected End Date";
        TrainingApplication.Trainer := GroupTrainingHeader.Trainer;
        TrainingApplication.Validate("HRO No", HumanResourcesSetup.HRO);
        TrainingApplication.Status := TrainingApplication.Status::New;
        TrainingApplication."Expected Cost" := TrainingGroupLines."Approved Cost";
        TrainingApplication."CPD Approved Cost" := TrainingGroupLines."Approved Cost";
        TrainingApplication."Created By" := UserId;
        TrainingApplication."Created On" := Today;
        if TrainingApplication.Insert then begin
            GroupTrainingHeader.Status := GroupTrainingHeader.Status::Applied;
            GroupTrainingHeader.Modify;
        end;

        CostStagingBreakdown.Reset();
        CostStagingBreakdown.SetRange("Application No", GroupTrainingHeader."Group Training No");
        if CostStagingBreakdown.FindSet then begin
            repeat
                TrainingCostBreakdown.Init;
                TrainingCostBreakdown.TransferFields(CostStagingBreakdown);
                TrainingCostBreakdown."Application No" := ApplicationNo;
                TrainingCostBreakdown.Insert;
            until CostStagingBreakdown.Next = 0;
        end;

        TrainingStagingGrants.Reset();
        TrainingStagingGrants.SetRange("Application No", TrainingGroupLines."Group Training No");
        if TrainingStagingGrants.FindSet then begin
            repeat
                TrainingGrants.Init;
                TrainingGrants.TransferFields(TrainingStagingGrants);
                TrainingGrants."Application No" := ApplicationNo;
                TrainingGrants.Insert;
            until TrainingStagingGrants.Next = 0;
        end;

        exit(ApplicationNo);
    end;

    //[Scope('Personalization')]
    procedure IanMakeTrainingApplicationFromAcademic(GroupNoCode: Code[20]; EmpNo: Code[20]) ApplicationNo: Code[20]
    var
        TrainingNeed: Record "Training Need";
        TrainingApplication: Record "Training Application";
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        AcademicTraining: Record "Academic Training";
        TrainingGroupLines: Record "Program Training Lines";
        CostStagingBreakdown: Record "Cost Staging Breakdown";
        TrainingCostBreakdown: Record "Training Cost Breakdown";
        TrainingStagingGrants: Record "Training Staging Grants";
        TrainingGrants: Record "Training Grants";
        TrainingDuration: Duration;
        TrainingCategory: Record "Training Category";
        TrainingTypes: Record "Training Types";
        TrainingCalender: Record "Training Calender";
    begin
        AcademicTraining.Get(GroupNoCode);

        TrainingCalender.Get(AcademicTraining."Training Calender");
        if TrainingCalender.Closed then
            Error('You are trying to apply a training application for a closed period');

        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField("Training Application Nos");
        TrainingApplication.Init;
        ApplicationNo := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Training Application Nos", Today, true);
        TrainingApplication."Application No" := ApplicationNo;
        TrainingApplication.Validate("Employee No", AcademicTraining."Employee No");
        TrainingApplication."Date of Application" := Today;
        TrainingApplication."Training Need" := AcademicTraining."Training Need";
        TrainingApplication."Training Need Description" := AcademicTraining."Training Need Description";
        TrainingCategory.Get(AcademicTraining."Training Category");
        TrainingTypes.Get(AcademicTraining."Training Type");
        TrainingApplication."Training Calender" := AcademicTraining."Training Calender";
        TrainingApplication."Training Category" := AcademicTraining."Training Category";
        TrainingApplication."Training Type" := AcademicTraining."Training Type";
        TrainingApplication."Training Category Name" := TrainingCategory."Category Description";
        TrainingApplication."Training Type Name" := TrainingTypes."Type Description";
        TrainingApplication."Start Date" := AcademicTraining."Expected Start Date";
        TrainingApplication."Training Title" := AcademicTraining."Training Title";
        TrainingApplication."End Date" := AcademicTraining."Expected End Date";
        TrainingApplication.Trainer := AcademicTraining.Trainer;
        AcademicTraining.CalcFields("Approved Cost");
        TrainingApplication.Validate("HRO No", HumanResourcesSetup.HRO);
        TrainingApplication.Status := TrainingApplication.Status::New;
        TrainingApplication."Expected Cost" := AcademicTraining."Approved Cost";
        TrainingApplication."CPD Approved Cost" := AcademicTraining."Approved Cost";
        TrainingApplication."Created By" := UserId;
        TrainingApplication."Created On" := Today;
        TrainingApplication.Venue := AcademicTraining.Venue;
        TrainingDuration := CreateDateTime(AcademicTraining."Expected End Date", 0T) - CreateDateTime(AcademicTraining."Expected Start Date", 0T);
        TrainingApplication.Period := Format(TrainingDuration);
        if TrainingApplication.Insert then begin
            AcademicTraining.Status := AcademicTraining.Status::Applied;
            AcademicTraining.Modify;
        end;

        CostStagingBreakdown.Reset();
        CostStagingBreakdown.SetRange("Application No", AcademicTraining."Group Training No");
        if CostStagingBreakdown.FindSet then begin
            repeat
                TrainingCostBreakdown.Init;
                TrainingCostBreakdown.TransferFields(CostStagingBreakdown);
                TrainingCostBreakdown."Application No" := ApplicationNo;
                TrainingCostBreakdown.Insert;
            until CostStagingBreakdown.Next = 0;
        end;

        TrainingStagingGrants.Reset();
        TrainingStagingGrants.SetRange("Application No", AcademicTraining."Group Training No");
        if TrainingStagingGrants.FindSet then begin
            repeat
                TrainingGrants.Init;
                TrainingGrants.TransferFields(TrainingStagingGrants);
                TrainingGrants."Application No" := ApplicationNo;
                TrainingGrants.Insert;
            until TrainingStagingGrants.Next = 0;
        end;

        exit(ApplicationNo);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleasTrainingApplication', '', false, false)]
    local procedure IanSendEmailOnTrainingApproval(var TrainingApp: Record "Training Application")
    var
        PortalReports: Codeunit "Portal Reports";
        FileName: Text;
        SenderName: Text;
        SenderAddress: Text;
        Recipient: list of [Text];
        subject: Text;
        Body: Text;
        Employee: Record Employee;
        AttachementFilePaths: Record "Attachement File Paths";
        ReportHeaderTemplate: Report "Training Award Letter";
        UserSetup: Record "User Setup";
        IansoftFactory: Codeunit IanSoftFactory;
        AttachmentType: Option PDF,Excel,Word;
        RecRef: RecordRef;
        TempBlob: Codeunit "Temp Blob";
        outStreamReport: OutStream;
        inStreamReport: InStream;
        fref: FieldRef;
        Mail: Codeunit "Email Message";
        Email: Codeunit Email;
        Outs: OutStream;
        DocStream: InStream;
        //TempBlob: Codeunit "Temp Blob";
    begin
        Employee.Get(TrainingApp."Employee No");

       // RecRef.GetTable(TrainingApp);
        // TempBlob.CreateOutStream(outStreamReport);
        // TempBlob.CreateInStream(inStreamReport);

        // Clear(ReportHeaderTemplate);
        // ReportHeaderTemplate.SetTableView(Employee);
        // Report.SaveAs(Report::"Employee Payslip2", TrainingApp."Application No", ReportFormat::Pdf, outStreamReport, RecRef);
        Recipient.Add(Employee."Company E-Mail");
        subject := 'Training Application Approval';
        Body := 'Dear ' + Format(Employee."First Name") + ',<br><br>I hope this email finds you well.<br><br>' +
        'This is to inform you that your training application of ' +
         Format(TrainingApp."Training Need Description") + ' has been successfully approved<br><br>' +
        'Attached please find the training application letter.<br><br>' +
        'Please make all the possible arrangement to attend the said training.' +
        '<br><br>We wish you the best in your training.<br><br>' +
        'Regards,<br>Human Resource Department.';
        UserSetup.Reset();
        UserSetup.SetRange("Perfomance Management", true);
        if UserSetup.FindSet then begin
            repeat
                Recipient.Add(UserSetup."E-Mail");
            until UserSetup.Next = 0;
        end;
         Clear(RecRef);
            Mail.Create(Recipient, Subject, Body, true);
            TempBlob.CreateOutStream(Outs);
            recRef.Open(Database::"Training Application");
            fref := RecRef.field(1);
            fref.setrange(TrainingApp."Application No");
            Report.SaveAs(Report::"Training Award Letter", '', ReportFormat::Pdf, Outs, RecRef);
            TempBlob.CreateInStream(DocStream);
            Mail.AddAttachment(StrSubstNo('%1 Training Application.pdf', TrainingApp."Application No"), 'pdf', DocStream);
            Email.Send(Mail);
            RecRef.Close();
            exit;  
       // IansoftFactory.IanSendEmailWithSingleAttachement(Recipient, Subject, Body, Subject, AttachmentType::PDF, inStreamReport);
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnReopenTrainingCalendar(TrainingCalendar: Record "Training Calender")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeReopenTrainingCalendar(TrainingCalendar: Record "Training Calender")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnAfterReopenTrainingCalendar(TrainingCalendar: Record "Training Calender")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Hr Training Management", 'IanOnReopenTrainingCalendar', '', false, false)]
    local procedure IanReopneCalendar(TrainingCalendar: Record "Training Calender")
    begin

        IanOnBeforeReopenTrainingCalendar(TrainingCalendar);
        TrainingCalendar.Validate(Closed, false);
        TrainingCalendar."Current Period" := true;
        TrainingCalendar."Reopened On" := CreateDateTime(Today, Time);
        TrainingCalendar."Reopened By" := UserId;
        TrainingCalendar.Modify(true);

        IanOnAfterCLoseTrainingCalendar(TrainingCalendar);
    end;


    Procedure ExportTrainingTemplate()
    var
    AcademicTraining:  Record "Academic Training";
    CostStagingBreakdown: Record "Cost Staging Breakdown";
    begin
        FileName := 'CPD Training';
        AcademicTraining.Reset();
        ExcelBuf.DeleteAll();
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Trainings', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn(AcademicTraining.FieldCaption("Group Training No"), false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        // ExcelBuf.AddColumn('Department Code', false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Staff No.', false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(AcademicTraining.FieldCaption("Training Type"), false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(AcademicTraining.FieldCaption("Training Category"), false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(AcademicTraining.FieldCaption("Training Need"), false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(AcademicTraining.FieldCaption("Training Need Description"), false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(AcademicTraining.FieldCaption("Expected Start Date"), false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(AcademicTraining.FieldCaption("Expected End Date"), false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(AcademicTraining.FieldCaption("Training Title"), false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(AcademicTraining.FieldCaption(Trainer), false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(AcademicTraining.FieldCaption(Venue), false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(AcademicTraining.FieldCaption("Training Calender"), false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.CreateNewBook('Academic Trainings');
        ExcelBuf.WriteSheet('Academic Trainings', CompanyName, UserId);
        CostStagingBreakdown.Reset();
        ExcelBuf.SelectOrAddSheet('Cost BreakDown');
        ExcelBuf.DeleteAll();
        ExcelBuf.ClearNewRow();
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Training Costs', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn(AcademicTraining.FieldCaption("Group Training No"), false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(CostStagingBreakdown.FieldCaption("Employee No"), false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(CostStagingBreakdown.FieldCaption("Cost Description"), false, '', true, false, true, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(CostStagingBreakdown.FieldCaption(Amount), false, '', true, false, true, '', ExcelBuf."Cell Type"::Number);
        ExcelBuf.WriteSheet('Cost BreakDown', CompanyName, UserId);
        ExcelBuf.CloseBook();
        ExcelBuf.SetFriendlyFilename((FileName));
        ExcelBuf.OpenExcel();
    end;

    Local Procedure ImportTrainings()
    var
        AcademicTraining: Record "Academic Training";
        RowNo: Integer;
        ColNo: Integer;
        LineNo: Integer;
        MaxRowNo: Integer;
        RecRef: RecordRef;
        FRef: FieldRef;
    begin
        RowNo := 0;
        ColNo := 0;
        MaxRowNo := 0;
        LineNo := 0;
        ExcelBuf.Reset();
        if ExcelBuf.FindLast() then
            MaxRowNo := ExcelBuf."Row No.";
        RecRef.Open(Database::"Academic Training");
        for RowNo := 3 to MaxRowNo do begin
            RecRef.Init();
            LineNo := LineNo + 10000;
            fref := RecRef.Field(1);
            fref.Value(AcademicTraining."Group Training No");
            Evaluate(fref, GetValueAtCell(RowNo, 1));
            fref := RecRef.Field(22);
            fref.Value(AcademicTraining."Employee No");
            Evaluate(fref, GetValueAtCell(RowNo, 2));
            fref.Validate();
            fref := RecRef.Field(12);
            fref.Value(AcademicTraining."Training Type");
            Evaluate(fref, GetValueAtCell(RowNo, 3));
            fref.Validate();
            fref := RecRef.Field(13);
            fref.Value(AcademicTraining."Training Category");
            Evaluate(fref, GetValueAtCell(RowNo, 4));
            fref.Validate();
            fref := RecRef.Field(14);
            fref.Value(AcademicTraining."Training Need");
            Evaluate(fref, GetValueAtCell(RowNo, 5));
            fref.Validate();
            fref := RecRef.Field(15);
            fref.Value(AcademicTraining."Training Need Description");
            Evaluate(fref, GetValueAtCell(RowNo, 6));
            fref.Validate();
            fref := RecRef.Field(16);
            fref.Value(AcademicTraining."Expected Start Date");
            Evaluate(fref, GetValueAtCell(RowNo, 7));
            fref.Validate();
            fref := RecRef.Field(17);
            fref.Value(AcademicTraining."Expected End Date");
            Evaluate(fref, GetValueAtCell(RowNo, 8));
            fref.Validate();
            fref := RecRef.Field(3);
            fref.Value(AcademicTraining."Training Title");
            Evaluate(fref, GetValueAtCell(RowNo, 9));
            fref.Validate();
            fref := RecRef.Field(10);
            fref.Value(AcademicTraining.Trainer);
            Evaluate(fref, GetValueAtCell(RowNo, 10));
            fref.Validate();
            fref := RecRef.Field(19);
            fref.Value(AcademicTraining.Venue);
            Evaluate(fref, GetValueAtCell(RowNo, 11));
            fref.Validate();
            fref := RecRef.Field(20);
            fref.Value(AcademicTraining."Training Calender");
            Evaluate(fref, GetValueAtCell(RowNo, 12));
            fref.Validate();
            RecRef.Insert(true);
        end;
        RecRef.Close();
    end;

    procedure ImportAcademicTraining(): Boolean
    var
        FileMgt: Codeunit "File Management";
        IStream: InStream;
        FromFile: Text[100];
    begin
        UploadIntoStream(UploadExcelMsg, '', '', FromFile, IStream);
        if FromFile <> '' then begin
            FileName := FileMgt.GetFileName(FromFile);
            SheetName := 'Academic Trainings';
        end else
            Error(NoFileFoundMsg);
        ExcelBuf.Reset();
        ExcelBuf.DeleteAll();
        ExcelBuf.OpenBookStream(IStream, SheetName);
        ExcelBuf.ReadSheet();
        ImportTrainings;
        if FromFile <> '' then begin
            FileName := FileMgt.GetFileName(FromFile);
            SheetName := 'Cost BreakDown';
        end else
            Error(NoFileFoundMsg);
        ExcelBuf.Reset();
        ExcelBuf.DeleteAll();
        ExcelBuf.OpenBookStream(IStream, SheetName);
        ExcelBuf.ReadSheet();
        ImportTrainingCost;
        exit(true);
    end;

    Local procedure ImportTrainingCost()
    var
    CostStagingBreakdown: Record "Cost Staging Breakdown";
        RowNo: Integer;
        ColNo: Integer;
        LineNo: Integer;
        MaxRowNo: Integer;
        RecRef: RecordRef;
        FRef: FieldRef;
    begin
        RowNo := 0;
        ColNo := 0;
        MaxRowNo := 0;
        LineNo := 0;
        ExcelBuf.Reset();
        if ExcelBuf.FindLast() then
            MaxRowNo := ExcelBuf."Row No.";
        RecRef.Open(Database::"Cost Staging Breakdown");
        for RowNo := 3 to MaxRowNo do begin
            RecRef.Init();
            LineNo := LineNo + 10000;
            fref := RecRef.Field(1);
            fref.Value(CostStagingBreakdown."Application No");
            Evaluate(fref, GetValueAtCell(RowNo, 1));
            fref := RecRef.Field(6);
            fref.Value(CostStagingBreakdown."Employee No");
            Evaluate(fref, GetValueAtCell(RowNo, 2));
            fref.Validate();
            fref := RecRef.Field(2);
            fref.Value(CostStagingBreakdown."Cost Description");
            Evaluate(fref, GetValueAtCell(RowNo, 3));
            fref.Validate();
            fref := RecRef.Field(3);
            fref.Value(CostStagingBreakdown.Amount);
            Evaluate(fref, GetValueAtCell(RowNo, 4));
            fref.Validate();
            fref := RecRef.Field(4);
            fref.Value(CostStagingBreakdown."Line No");
            Evaluate(fref,Format(CostStagingBreakdown.GetLastEntryNo() +1));
             RecRef.Insert(true);
        end;
        RecRef.Close();
    end;

    procedure ReadExcelSheet()
    var
        FileMgt: Codeunit "File Management";
        IStream: InStream;
        FromFile: Text[100];
    begin
        UploadIntoStream(UploadExcelMsg, '', '', FromFile, IStream);
        if FromFile <> '' then begin
            FileName := FileMgt.GetFileName(FromFile);
            SheetName := ExcelBuf.SelectSheetsNameStream(IStream);
        end else
            Error(NoFileFoundMsg);
        ExcelBuf.Reset();
        ExcelBuf.DeleteAll();
        ExcelBuf.OpenBookStream(IStream, SheetName);
        ExcelBuf.ReadSheet();
    end;

    local procedure GetValueAtCell(RowNo: Integer; ColNo: Integer): Text
    begin

        ExcelBuf.Reset();
        If ExcelBuf.Get(RowNo, ColNo) then
            exit(ExcelBuf."Cell Value as Text")
        else
            exit('');
    end;

    var
        Createexcelfile: Codeunit "Create Excell File";
        ExcelBuf: Record "Excel Buffer" temporary;
        ExcelBuf1: Record "Excel Buffer" temporary;
        outStreamReport: OutStream;
        inStreamReport: InStream;
        Parameters: Text;
        tempBlob: Codeunit "Temp Blob";
        ExcelFileName: Label 'Academic_Training_%1';
        WrkbookLbl: Label 'Academic Trainings';
         MaxCol: Integer;
        BatchName: Code[10];
        FileName: Text[100];
        SheetName: Text[100];
        UploadExcelMsg: Label 'Please Choose the Excel file.';
        NoFileFoundMsg: Label 'No Excel file found!';
        BatchISBlankMsg: Label 'Batch name is blank';
        ExcelImportSucess: Label 'Excel is successfully imported.';
        Pack: Page "Config. Package Card";

    Procedure RequestTrainingNeedApproval(TrainingNeed: Record "Training Need")
    var
        PageManagement: Codeunit "Page Management";
        RecRef: RecordRef;
        DocumentURL: Text;
    begin
        Recref := TrainingNeed.RecordId.GetRecord();
        DocumentURL := PageManagement.GetWebUrl(RecRef, Page::"Training Need Card");
        SendTraininingNeedToLineManager(TrainingNeed."Document No", DocumentURL);
    end;

    Procedure SendTraininingNeedToLineManager(TrainingNeedNo: Code[20]; UrLToSend: Text)
    var
        TrainingNeed: Record "Training Need";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Emp: Record Employee;
        Sup: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
        ApprovalsMgmtExt: Codeunit "Approvals Mgmt. Ext";
    begin
        TrainingNeed.Reset();
        TrainingNeed.Get(TrainingNeedNo);
        OnbeforeSendTrainingNeedToLineManager(TrainingNeed);
        IF ApprovalsMgmtExt.CheckTrainingNeedApprovalsWorkflowEnabled(TrainingNeed) then
                        ApprovalsMgmtExt.OnSendTrainingNeedForApproval(TrainingNeed);
        exit;
        TrainingNeed.Status := TrainingNeed.Status::"Pending Approval";
        TrainingNeed."Approval Status" := TrainingNeed."Approval Status"::Supervisor;
        TrainingNeed.Validate("Employee No");
        TrainingNeed.Modify;
        Emp.Get(TrainingNeed."Employee No");
        Sup.Get(Emp."Manager No.");
        Recepient.Add(Sup."Company E-Mail");
        Subject := 'Training Need Approval';
        Body := 'Dear ' + Format(Sup.FullName()) + ', <br><br>' + Format(Emp.FullName()) + '<b> (' + Emp."No." + ')<b>' +
              ' has sent their training need for approval. <br>Kindly follow the Link below to send to indicate your comments and send it to HR for closure: <br><a>' +
              Format(UrLToSend) + '<\a> <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnbeforeSendTrainingNeedToLineManager(TrainingNeed: Record "Training Need")
    begin
    end;

    Procedure ApproveTrainingNeed(TrainingNeedNo: Code[20]; UrLToSend: Text)
    var
        TrainingNeed: Record "Training Need";
        HR: Boolean;
    begin

        TrainingNeed.Reset();
        TrainingNeed.Get(TrainingNeedNo);
        // if TrainingNeed."Approval Status" = TrainingNeed."Approval Status"::HR then
        //     HR := true
        // else
        //     HR := false;
        // if HR then
        HRApproveTrainingNeed(TrainingNeedNo, UrLToSend)
        // else
        //     LineManagerApproveTrainingNeed(TrainingNeedNo, UrLToSend);
    end;

    local Procedure LineManagerApproveTrainingNeed(TrainingNeedNo: Code[20]; UrLToSend: Text)
    var
        TrainingNeed: Record "Training Need";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Emp: Record Employee;
        Sup: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        TrainingNeed.Reset();
        TrainingNeed.Get(TrainingNeedNo);
        OnbeforeLineManagerApproveTrainingNeed(TrainingNeed);
        TrainingNeed.Status := TrainingNeed.Status::"Pending Approval";
        TrainingNeed."Approval Status" := TrainingNeed."Approval Status"::HR;
        TrainingNeed.Modify;
        ForwardTrainingNeedToHR(TrainingNeed);
        Emp.Get(TrainingNeed."Employee No");
        Sup.Get(TrainingNeed.Supervisor);
        Recepient.Add(Emp."Company E-Mail");
        Subject := 'Training Need Approval';
        Body := 'Dear ' + Format(Emp.FullName()) + ', <br><br>' + Format(Sup.FullName()) +
              ' has approved your training need ' + TrainingNeed.Description + ' (' + TrainingNeed."Document No" + ')' + ' and has been forwarded to Human Resources Department for Approval.<a>' +
              Format(UrLToSend) + '</a> <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnbeforeLineManagerApproveTrainingNeed(TrainingNeed: Record "Training Need")
    begin
    end;

    Procedure RejectTrainingNeed(TrainingNeedNo: Code[20])
    var
        TrainingNeed: Record "Training Need";
    begin
        TrainingNeed.Get(TrainingNeedNo);
        RejectTrainingNeed(TrainingNeed);
    end;

    local Procedure RejectTrainingNeed(TrainingNeed: Record "Training Need")
    var

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Emp: Record Employee;
        Sup: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
        RejectionComment: Text;
        HR: Boolean;
    begin
        OnbeforeLineManagerRejectTrainingNeed(TrainingNeed);
        if TrainingNeed."Approval Status" = TrainingNeed."Approval Status"::HR then begin
            RejectionComment := TrainingNeed."HR Comment";
            HR := true;
        end
        else
            RejectionComment := TrainingNeed."Supervisor Comment";
        TrainingNeed.Status := TrainingNeed.Status::Rejected;
        TrainingNeed."Approval Status" := TrainingNeed."Approval Status"::Rejected;
        TrainingNeed.Modify;

        Emp.Get(TrainingNeed."Employee No");
        if HR then
            Sup.Get(TrainingNeed.HRO)
        else
            Sup.Get(Emp."Manager No.");
        Recepient.Add(Emp."Company E-Mail");
        Subject := 'Training Need Rejection';
        Body := 'Dear ' + Format(Emp.FullName()) + ', <br><br>' + Format(Sup.FullName()) +
              ' has rejected your training need ' + TrainingNeed.Description + ' (' + TrainingNeed."Document No" + ')';
        Body := Body + ' with the following comments:';
        Body := Body + '<br><br>' + Format(RejectionComment) + '<br><br>';
        Body := Body + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnbeforeLineManagerRejectTrainingNeed(TrainingNeed: Record "Training Need")
    begin
    end;

    Procedure ForwardTrainingNeedToHR(TrainingNeed: Record "Training Need")
    var

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Emp: Record Employee;
        Sup: Record Employee;
        HR: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        OnbeforeForwardTrainingNeedToHR(TrainingNeed);
        TrainingNeed.Status := TrainingNeed.Status::"Pending Approval";
        TrainingNeed."Approval Status" := TrainingNeed."Approval Status"::HR;
        TrainingNeed.Modify;
        Emp.Get(TrainingNeed."Employee No");
        Sup.Get(TrainingNeed.Supervisor);
        HR.Get(TrainingNeed.HRO);
        Recepient.Add(HR."Company E-Mail");
        Subject := 'Training Need Approval';
        Body := 'Dear ' + Format(HR.FullName()) + ', <br><br>' +
                Format(Sup.FullName()) + ' has approved ' + Emp.FullName() + ' (' + Emp."No." + ')' + 'training need ' + TrainingNeed.Description + ' (' + TrainingNeed."Document No" + ')' +
                ' and has been forwarded to Human Resources Department for your Approval.';
        Body := Body + ' with the following comments:';
        Body := Body + '<br><br>' + Format(TrainingNeed."Supervisor Comment") + '<br><br>';
        Body := Body + 'Kindly log into the employee self service to approve or reject the training need.<br><br>';
        Body := Body + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[IntegrationEvent(false, false)]
    local procedure OnbeforeForwardTrainingNeedToHR(TrainingNeed: Record "Training Need")
    var
        HumanResourcesSetup: Record "Human Resources Setup";
    begin
        if HumanResourcesSetup.Get then
            HumanResourcesSetup.TestField(HRO);
    end;

    local Procedure HRApproveTrainingNeed(TrainingNeedNo: Code[20]; UrLToSend: Text)
    var
        TrainingNeed: Record "Training Need";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Emp: Record Employee;
        HR: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
        RejectionComment: Text;
    begin
        TrainingNeed.Reset();
        TrainingNeed.Get(TrainingNeedNo);
        OnbeforeHRApproveTrainingNeed(TrainingNeed);
        TrainingNeed.Status := TrainingNeed.Status::Approved;
        TrainingNeed."Approval Status" := TrainingNeed."Approval Status"::Approved;
        TrainingNeed.Modify;
        OnafterHRApproveTrainingNeed(TrainingNeed);
        Emp.Get(TrainingNeed."Employee No");
        HR.Get(TrainingNeed.HRO);
        Recepient.Add(Emp."Company E-Mail");
        Subject := 'Training Need Approval';
        Body := 'Dear ' + Format(Emp.FullName()) + ', <br><br>' + Format(HR.FullName()) +
              ' has approved your training need ' + TrainingNeed.Description + ' (' + TrainingNeed."Document No" + ')' +
              ' and is now included in the Annual Training Plan.<a>';
        // Body := Body + 'with the following comments:';
        // Body := Body + '<br><br>' + Format(TrainingNeed."HR Comment") + '<br><br>';
        Body := Body + Format(UrLToSend) + '</a>  <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnbeforeHRApproveTrainingNeed(TrainingNeed: Record "Training Need")
    begin
    end;

    //[IntegrationEvent(false, false)]
    local procedure OnafterHRApproveTrainingNeed(TrainingNeed: Record "Training Need")
    begin
        SendTrainingNeedToTrainingPlan(TrainingNeed);
    end;

    Procedure ApproveTrainingNeed(TrainingNeed: Record "Training Need")
    var
        PageManagement: Codeunit "Page Management";
        RecRef: RecordRef;
        DocumentURL: Text;
    begin
        RecRef := TrainingNeed.RecordId.GetRecord();
        DocumentURL := PageManagement.GetWebUrl(RecRef, Page::"Training Need Card");
        ApproveTrainingNeed(TrainingNeed."Document No", DocumentURL);
    end;


    Procedure SendTrainingNeedToTrainingPlan(TrainingNeed: Record "Training Need")
    var
        TrainingPlan: Record "Training Plan";
        TrainingPlanLine: Record "Training Plan Line";
        TrainingPlanLineb: Record "Training Plan Line";
        TrainingCalendar: Record "Training Calender";
        Noseries: Codeunit "No. Series";
        HumanResourcesSetup: Record "Human Resources Setup";
    begin
        if TrainingNeed."Sent To Plan" and (TrainingNeed."Plan Line No." <> 0) then begin
            TrainingPlanLineb.Reset();
            TrainingPlanLineb.SetRange("Training Calender", TrainingNeed."Training Calender");
            TrainingPlanLineb.SetRange("Line No.", TrainingNeed."Plan Line No.");
            if TrainingPlanLineb.FindFirst() then begin
                TrainingPlanLineb.Validate("Training Calender", TrainingNeed."Training Calender");
                TrainingPlanLineb.Validate(Type, TrainingPlanLine.Type::Individual);
                TrainingPlanLineb.Validate("Need No.", TrainingNeed."Document No");
                TrainingPlanLineb.Validate("Employee No.", TrainingNeed."Employee No");
                TrainingPlanLineb."Training Need Description" := TrainingNeed.Description;
                TrainingPlanLineb."Training Objective" := TrainingNeed."Training Objective";
                TrainingPlanLineb.Validate("Training Source", TrainingNeed."Training Source");
                TrainingPlanLineb.Venue := TrainingNeed.Venue;
                TrainingPlanLineb."Expected Start Date" := TrainingNeed."Expected Start Date";
                TrainingPlanLineb."Expected End Date" := TrainingNeed."Expected End Date";
                TrainingPlanLineb.Validate("Training Category", TrainingNeed."Training Category");
                TrainingPlanLineb."Training Title" := TrainingNeed."Training Title";
                TrainingPlanLineb.Validate(Trainer, TrainingNeed."Proposed Trainer");
                TrainingPlanLineb."Training Mode" := TrainingNeed."Training Mode";
                TrainingPlanLineb.Modify(true);
                DeleteTrainingPlanCost(TrainingPlanLineb);
                CopyTrainingNeedCostToPlan(TrainingNeed, TrainingPlanLineb);
            end else
                Error('Training Plan Line not found');
            exit;
        end;
        TrainingPlan.Reset();
        TrainingPlan.setrange("Calender Code", TrainingNeed."Training Calender");
        if not TrainingPlan.FindFirst() then begin
            TrainingPlan.Init();
            TrainingPlan.Validate("Calender Code", TrainingNeed."Training Calender");
            HumanResourcesSetup.Get;
            TrainingPlan."Plan No." := Noseries.GetNextNo(HumanResourcesSetup."Training Plan Nos");
            TrainingPlan.Insert();
        end;
        TrainingPlanLine.Init();
        TrainingPlanLine.Validate("Training Calender", TrainingNeed."Training Calender");
        TrainingPlanLine.Validate(Type, TrainingPlanLine.Type::Individual);
        TrainingPlanLine.Validate("Need No.", TrainingNeed."Document No");
        TrainingPlanLine.Validate("Employee No.", TrainingNeed."Employee No");
        TrainingPlanLine."Training Need Description" := TrainingNeed.Description;
        TrainingPlanLine."Training Objective" := TrainingNeed."Training Objective";
        TrainingPlanLine.Validate("Training Source", TrainingNeed."Training Source");
        TrainingPlanLine.Validate("Training Category", TrainingNeed."Training Category");
        TrainingPlanLine."Training Title" := TrainingNeed."Training Title";
        TrainingPlanLine."Expected Start Date" := TrainingNeed."Expected Start Date";
        TrainingPlanLine."Expected End Date" := TrainingNeed."Expected End Date";
        TrainingPlanLine.Venue := TrainingNeed.Venue;
        TrainingPlanLine.Validate(Trainer, TrainingNeed."Proposed Trainer");
        TrainingPlanLine."Training Mode" := TrainingNeed."Training Mode";
        // TrainingPlanLine.GetNextNo(TrainingPlanLine);
        if TrainingPlanLine.Insert(true) then begin
            CopyTrainingNeedCostToPlan(TrainingNeed, TrainingPlanLine);
            TrainingNeed."Sent To Plan" := true;
            TrainingNeed."Plan Line No." := TrainingPlanLine."Line No.";
            TrainingNeed.Modify(true);
        end else
            Error('Could not insert training plan line');
    end;

    local procedure DeleteTrainingPlanCost(TrainingPlanLine: Record "Training Plan Line")
    var
        TrainingPlanCost: Record "Training Plan Cost";
    begin
        TrainingPlanCost.Reset();
        TrainingPlanCost.SetRange("Training Calender", TrainingPlanLine."Training Calender");
        TrainingPlanCost.SetRange("Plan Line No.", TrainingPlanLine."Line No.");
        if TrainingPlanCost.FindSet() then begin
            TrainingPlanCost.DeleteAll();
        end;
    end;

    Local procedure CopyTrainingNeedCostToPlan(TrainingNeed: Record "Training Need"; TrainingPlanLine: Record "Training Plan Line")
    var
        TrainingNeedCost: Record "Training Need Cost";
        TrainingPlanCost: Record "Training Plan Cost";
    begin
        TrainingNeedCost.Reset();
        TrainingNeedCost.SetRange("Need No.", TrainingNeed."Document No");
        if TrainingNeedCost.FindSet() then begin
            repeat
                TrainingPlanCost.Init();
                TrainingPlanCost."Cost Description" := TrainingNeedCost."Cost Description";
                TrainingPlanCost.Amount := TrainingNeedCost.Amount;
                TrainingPlanCost."Training Calender" := TrainingPlanLine."Training Calender";
                TrainingPlanCost."Plan Line No." := TrainingPlanLine."Line No.";
                TrainingPlanCost."Employee No" := TrainingNeed."Employee No";
                TrainingPlanCost."Line No" := TrainingPlanCost.GetNextEntryNo;
                if not TrainingPlanCost.Insert() then
                    Error('Could not insert training plan cost');
            until TrainingNeedCost.Next = 0;
        end;
    end;


    Procedure RequestGroupTrainingApproval(TrainingNeed: Record "Group Training Header")
    var
        PageManagement: Codeunit "Page Management";
        RecRef: RecordRef;
        DocumentURL: Text;
    begin
        RecRef := TrainingNeed.RecordId.GetRecord();
        DocumentURL := PageManagement.GetWebUrl(RecRef, Page::"Group Training Card");
        RequestGroupTrainingApproval(TrainingNeed."Group Training No", DocumentURL);
    end;

    Procedure RequestGroupTrainingApproval(TrainingNeedNo: Code[20]; UrLToSend: Text)
    var
        TrainingNeed: Record "Group Training Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Emp: Record Employee;
        Sup: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
        TrainingCalendar: Record "Training Calender";
        TrainingNeedLine: Record "Training Group Lines";
        ApprovalsMgmtExt: Codeunit "Approvals Mgmt. Ext";
    begin
        TrainingNeed.Reset();
        TrainingNeed.Get(TrainingNeedNo);
        TrainingNeed.TestField("Employee No");
        OnbeforeRequestGroupTrainingApproval(TrainingNeed);
        if ApprovalsMgmtExt.CheckGroupTrainingApprovalsWorkflowEnabled(TrainingNeed) then
                       ApprovalsMgmtExt.OnSendGroupTrainingForApproval(TrainingNeed);
                       exit;
        TrainingNeed.Status := TrainingNeed.Status::"Pending Approval";
        TrainingNeed."Approval Status" := TrainingNeed."Approval Status"::Supervisor;
        TrainingNeed.Validate("Employee No");
        TrainingNeed.Modify;
        Emp.Get(TrainingNeed."Employee No");
        Sup.Get(Emp."Manager No.");
        Recepient.Add(Sup."Company E-Mail");
        Subject := 'Group Training Need Approval';
        Body := 'Dear ' + Format(Sup.FullName()) + ', <br><br>' + Format(Emp.FullName()) + '<b> (' + Emp."No." + ')<b>' +
              ' has sent their group training need for approval. <br>Kindly follow the Link below to send to indicate your comments and send it to HR for closure: <br><a>' +
              Format(UrLToSend) + '</a>  <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnbeforeRequestGroupTrainingApproval(TrainingNeed: Record "Group Training Header")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", IanOnAfterReleaseGroupTraining, '', false, false)]
    local procedure IanOnAfterReleaseGroupTraining(var GroupTraining: Record "Group Training Header")
    begin
        ApproveGroupTrainingNeed(GroupTraining);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", IanOnAfterReleaseTrainingNeed, '', false, false)]
    local procedure IanOnAfterReleaseTrainingNeed(var TrainingNeed: Record "Training Need")
    begin
        ApproveTrainingNeed(TrainingNeed);
    end;
    Procedure ApproveGroupTrainingNeed(TrainingNeed: Record "Group Training Header")
    var
        PageManagement: Codeunit "Page Management";
        RecRef: RecordRef;
        DocumentURL: Text;
    begin
        RecRef := TrainingNeed.RecordId.GetRecord();
        DocumentURL := PageManagement.GetWebUrl(RecRef, Page::"Group Training Card");
        ApproveGroupTrainingNeed(TrainingNeed."Group Training No", DocumentURL);
    end;

    Procedure ApproveGroupTrainingNeed(TrainingNeedNo: Code[20]; UrLToSend: Text)
    var
        TrainingNeed: Record "Group Training Header";
        HR: Boolean;
    begin
        TrainingNeed.Reset();
        TrainingNeed.Get(TrainingNeedNo);
        // if TrainingNeed."Approval Status" = TrainingNeed."Approval Status"::HR then
        //     HR := true
        // else
        //     HR := false;
        // if HR then
        HRApproveGroupTrainingNeed(TrainingNeedNo, UrLToSend)
        // else
        //     LineManagerApproveGroupTrainingNeed(TrainingNeedNo, UrLToSend);
    end;

    local Procedure LineManagerApproveGroupTrainingNeed(TrainingNeedNo: Code[20]; UrLToSend: Text)
    var
        TrainingNeed: Record "Group Training Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Emp: Record Employee;
        Sup: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
        TrainingCalendar: Record "Training Calender";
        TrainingNeedLine: Record "Training Group Lines";
    begin
        TrainingNeed.Reset();
        TrainingNeed.Get(TrainingNeedNo);
        OnbeforeLineManagerApproveGroupTrainingNeed(TrainingNeed);
        TrainingNeed.Status := TrainingNeed.Status::"Pending Approval";
        TrainingNeed."Approval Status" := TrainingNeed."Approval Status"::HR;
        TrainingNeed.Modify;
        ForwardGroupTrainingToHR(TrainingNeed);
        Emp.Get(TrainingNeed."Employee No");
        Sup.Get(TrainingNeed.Supervisor);
        Recepient.Add(Emp."Company E-Mail");
        Subject := 'Group Training Need Approval';
        Body := 'Dear ' + Format(Emp.FullName()) + ', <br><br>' + Format(Sup.FullName()) +
              ' has approved your group training need ' + TrainingNeed."Training Need" + ' (' + TrainingNeed."Group Training No" + ')' + ' and has been forwarded to Human Resources Department for Approval.<a>' +
              Format(UrLToSend) + '</a>  <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnbeforeLineManagerApproveGroupTrainingNeed(TrainingNeed: Record "Group Training Header")
    begin
    end;

    Procedure RejectGroupTrainingNeed(TrainingNeedNo: Code[20])
    var
        TrainingNeed: Record "Group Training Header";
    begin
        TrainingNeed.Get(TrainingNeedNo);
        RejectGroupTrainingNeed(TrainingNeed);
    end;

    local Procedure RejectGroupTrainingNeed(TrainingNeed: Record "Group Training Header")
    var
        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Emp: Record Employee;
        Sup: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
        RejectionComment: Text;
        HR: Boolean;
    begin
        OnbeforeLineManagerRejectGroupTrainingNeed(TrainingNeed);
        if TrainingNeed."Approval Status" = TrainingNeed."Approval Status"::HR then begin
            RejectionComment := TrainingNeed."HR Comment";
            HR := true;
        end
        else
            RejectionComment := TrainingNeed."Supervisor Comment";
        TrainingNeed.Status := TrainingNeed.Status::Rejected;
        TrainingNeed."Approval Status" := TrainingNeed."Approval Status"::Rejected;
        TrainingNeed.Modify;

        Emp.Get(TrainingNeed."Employee No");
        if HR then
            Sup.Get(TrainingNeed.HRO)
        else
            Sup.Get(Emp."Manager No.");
        Recepient.Add(Emp."Company E-Mail");
        Subject := 'Group Training Need Rejection';
        Body := 'Dear ' + Format(Emp.FullName()) + ', <br><br>' + Format(Sup.FullName()) +
              ' has rejected your group training need ' + TrainingNeed."Training Need" + ' (' + TrainingNeed."Group Training No" + ')';
        Body := Body + ' with the following comments:';
        Body := Body + '<br><br>' + Format(RejectionComment) + '<br><br>';
        Body := Body + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnbeforeLineManagerRejectGroupTrainingNeed(TrainingNeed: Record "Group Training Header")
    begin
    end;

    Procedure ForwardGroupTrainingToHR(TrainingNeed: Record "Group Training Header")
    var
        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Emp: Record Employee;
        Sup: Record Employee;
        HR: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
        TrainingCalendar: Record "Training Calender";
        TrainingNeedLine: Record "Training Group Lines";
    begin
        OnbeforeForwardGroupTrainingToHR(TrainingNeed);
        TrainingNeed.Status := TrainingNeed.Status::"Pending Approval";
        TrainingNeed."Approval Status" := TrainingNeed."Approval Status"::HR;
        TrainingNeed.Modify;
        Emp.Get(TrainingNeed."Employee No");
        Sup.Get(TrainingNeed.Supervisor);
        HR.Get(TrainingNeed.HRO);
        Recepient.Add(HR."Company E-Mail");
        Subject := 'Group Training Need Approval';
        Body := 'Dear ' + Format(HR.FullName()) + ', <br><br>' +
                Format(Sup.FullName()) + ' has approved  group training need ' + TrainingNeed."Training Need" + ' (' + TrainingNeed."Group Training No" + ')' +
                'sent by' + Emp.FullName() + ' (' + Emp."No." + ')' + ' and has been forwarded to Human Resources Department for your Approval';
        Body := Body + ' with the following comments:';
        Body := Body + '<br><br>' + Format(TrainingNeed."Supervisor Comment") + '<br><br>';
        Body := Body + 'Kindly log into the employee self service to approve or reject the group training need.<br><br>';
        Body := Body + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;
    //[IntegrationEvent(false, false)]
    local procedure OnbeforeForwardGroupTrainingToHR(TrainingNeed: Record "Group Training Header")
    var
        HumanResourcesSetup: Record "Human Resources Setup";
    begin
        if HumanResourcesSetup.Get then
            HumanResourcesSetup.TestField(HRO);
    end;

    local procedure HRApproveGroupTrainingNeed(TrainingNeedNo: Code[20]; UrLToSend: Text)
    var
        TrainingNeed: Record "Group Training Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Emp: Record Employee;
        HR: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
        RejectionComment: Text;
        TrainingCalendar: Record "Training Calender";
        TrainingNeedLine: Record "Training Group Lines";
    begin
        TrainingNeed.Reset();
        TrainingNeed.Get(TrainingNeedNo);
        OnbeforeHRApproveGroupTrainingNeed(TrainingNeed);
        TrainingNeed.Status := TrainingNeed.Status::Approved;
        TrainingNeed."Approval Status" := TrainingNeed."Approval Status"::Approved;
        TrainingNeed.Modify;
        OnafterHRApproveGroupTrainingNeed(TrainingNeed);
        Emp.Get(TrainingNeed."Employee No");
        HR.Get(TrainingNeed.HRO);
        Recepient.Add(Emp."Company E-Mail");
        Subject := 'Group Training Need Approval';
        Body := 'Dear ' + Format(Emp.FullName()) + ', <br><br>' + Format(HR.FullName()) +
              ' has approved your group training need ' + TrainingNeed."Training Need" + ' (' + TrainingNeed."Group Training No" + ')' +
              ' and is now included in the Annual Training Plan.<a>';
        // Body := Body + 'with the following comments:';
        // Body := Body + '<br><br>' + Format(TrainingNeed."HR Comment") + '<br><br>';
        Body := Body + Format(UrLToSend) + '</a>  <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnbeforeHRApproveGroupTrainingNeed(TrainingNeed: Record "Group Training Header")
    begin
    end;
    //[IntegrationEvent(false, false)]
    local procedure OnafterHRApproveGroupTrainingNeed(TrainingNeed: Record "Group Training Header")
    begin
        SendGroupTrainingToTrainingPlan(TrainingNeed);
    end;

    Procedure SendGroupTrainingToTrainingPlan(TrainingNeed: Record "Group Training Header")
    var
        TrainingPlan: Record "Training Plan";
        TrainingPlanLine: Record "Training Plan Line";
        TrainingPlanLineb: Record "Training Plan Line";
        TrainingCalendar: Record "Training Calender";
        Noseries: Codeunit "No. Series";
        HumanResourcesSetup: Record "Human Resources Setup";
        TrainingGroupLine: Record "Training Group Lines";
        TrainingGroupLineB: Record "Training Group Lines";
    begin
        TrainingGroupLine.Reset();
        TrainingGroupLine.SetRange("Group Training No", TrainingNeed."Group Training No");
        TrainingGroupLine.SetRange("Sent To Plan", false);
        if TrainingGroupLine.FindSet() then begin
            repeat
                TrainingPlanLine.Init();
                TrainingPlanLine.Validate("Training Calender", TrainingNeed."Training Calender");
                TrainingPlanLine.Validate(Type, TrainingPlanLine.Type::"Group Training");
                TrainingPlanLine.Validate("Need No.", TrainingNeed."Group Training No");
                TrainingPlanLine.Validate("Employee No.", TrainingGroupLine."Employee No");
                TrainingPlanLine."Training Need Description" := TrainingNeed."Training Need";
                TrainingPlanLine."Training Objective" := TrainingNeed."Training Objective";
                TrainingPlanLine.Validate("Training Source", TrainingNeed."Training Source");
                TrainingPlanLine.Validate("Training Category", TrainingNeed."Training Category");
                TrainingPlanLine."Training Title" := TrainingNeed."Training Title";
                TrainingPlanLine."Expected Start Date" := TrainingNeed."Expected Start Date";
                TrainingPlanLine."Expected End Date" := TrainingNeed."Expected End Date";
                TrainingPlanLine.Venue := TrainingNeed.Venue;
                TrainingPlanLine.Validate(Trainer, TrainingNeed."Proposed Trainer");
                TrainingPlanLine."Training Mode" := TrainingNeed."Training Mode";
                // TrainingPlanLine.GetNextNo(TrainingPlanLine);
                if TrainingPlanLine.Insert(true) then begin
                    CopyGroupTrainingNeedCostToPlan(TrainingNeed, TrainingPlanLine);
                    TrainingGroupLine."Sent To Plan" := true;
                    TrainingGroupLine."Plan Line No." := TrainingPlanLine."Line No.";
                    TrainingNeed.Modify(true);
                end else
                    Error('Could not insert training plan line');
            until TrainingGroupLine.Next = 0;
        end;
    end;
    local Procedure CopyGroupTrainingNeedCostToPlan(TrainingNeed: Record "Group Training Header"; TrainingPlanLine: Record "Training Plan Line")
    var
        TrainingNeedCost: Record "Training Need Cost";
        TrainingPlanCost: Record "Training Plan Cost";
        TrainingGroupLine: Record "Training Group Lines";
    begin
        TrainingNeedCost.Reset();
        TrainingNeedCost.SetRange("Need No.", TrainingNeed."Group Training No");
        if TrainingNeedCost.FindSet() then begin
            repeat
                TrainingPlanCost.Init();
                TrainingPlanCost."Cost Description" := TrainingNeedCost."Cost Description";
                TrainingPlanCost.Amount := TrainingNeedCost.Amount;
                TrainingPlanCost."Training Calender" := TrainingPlanLine."Training Calender";
                TrainingPlanCost."Plan Line No." := TrainingPlanLine."Line No.";
                TrainingPlanCost."Employee No" := TrainingGroupLine."Employee No";
                TrainingPlanCost."Line No" := TrainingPlanCost.GetNextEntryNo;
                if not TrainingPlanCost.Insert() then
                    Error('Could not insert training plan cost');
            until TrainingNeedCost.Next = 0;
        end;
    end;


    Procedure SendTrainingPlanForApproval(TrainingPlan: Record "Training Plan")
    var
        PageManagement: Codeunit "Page Management";
        RecRef: RecordRef;
        DocumentURL: Text;
    begin
        RecRef := TrainingPlan.RecordId.GetRecord();
        DocumentURL := PageManagement.GetWebUrl(RecRef, Page::"Training Plan");
        SendTrainingPlanForApproval(TrainingPlan."Calender Code", DocumentURL);
    end;

    Procedure SendTrainingPlanForApproval(TrainingPlanNo: Code[20]; UrLToSend: Text)
    var
        TrainingPlan: Record "Training Plan";
        TrainingPlanLine: Record "Training Plan Line";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        HumanResourcesSetup: Record "Human Resources Setup";
        HR: Record Employee;
        HRO: Code[20];
    begin
        HumanResourcesSetup.Get();
        HRO := IanSoftFactory.GetCommitteeSecretary(HumanResourcesSetup."HR Advisory Committee");
        TrainingPlan.Reset();
        TrainingPlan.Get(TrainingPlanNo);
        OnbeforeSendTrainingPlanForApproval(TrainingPlan);
        TrainingPlan."Approval Status" := TrainingPlan."Approval Status"::HR;
        TrainingPlan.Approver := HRO;
        TrainingPlan.Modify;
        TrainingPlanLine.Reset();
        TrainingPlanLine.SetRange("Training Calender", TrainingPlan."Calender Code");
        TrainingPlanLine.SetRange(Status, TrainingPlanLine.Status::New);
        if TrainingPlanLine.FindSet() then begin
            repeat
                TrainingPlanLine.Status := TrainingPlanLine.Status::"Pending Approval";
                TrainingPlanLine.Modify(true);
            until TrainingPlanLine.Next = 0;
        end;

        HR.Get(HRO);
        Clear(Recepient);
        Recepient.Add(HR."Company E-Mail");
        Subject := 'Training Plan Approval';
        Body := 'Dear ' + Format(HR.FullName()) + ', <br><br>' +
              'Training Plan <b>' + TrainingPlanNo + '<b> has been sent for your approval.' +
              'Kindly log in to the employee self service portal to approve on behalf of the Human Resource Advisory Committee.<br><br>' +
              ' <br><br>' + IanSoftFactory.GetHRMailFooter(true);
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnbeforeSendTrainingPlanForApproval(TrainingPlan: Record "Training Plan")
    begin
    end;

    local Procedure ForwardTrainingPlanToCEOforApproval(TrainingPlan: Record "Training Plan")
    var
        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        OrganisationManagement: Codeunit "Organisation Management";
        Emp: Record Employee;
        CEO: Code[20];
    begin
        CEO := OrganisationManagement.GetExecutiveHeadEmpNo();
        OnbeforeForwardTrainingPlanToCEOforApproval(TrainingPlan);
        TrainingPlan."Approval Status" := TrainingPlan."Approval Status"::CEO;
        TrainingPlan.Approver := CEO;
        TrainingPlan.Modify;
        Emp.Get(CEO);
        Clear(Recepient);
        Recepient.Add(Emp."Company E-Mail");
        Subject := 'Training Plan Approval';
        Body := 'Dear ' + Format(Emp.FullName()) + ', <br><br>' +
              'Training Plan <b>' + TrainingPlan."Calender Code" + '<b> has been sent for your approval.' +
              'Kindly log in to the employee self service portal to action.<br><br>' +
              ' <br><br>' + IanSoftFactory.GetHRMailFooter(true);

    end;

    [IntegrationEvent(false, false)]
    local procedure OnbeforeForwardTrainingPlanToCEOforApproval(TrainingPlan: Record "Training Plan")
    begin
    end;

    Procedure ApproveTrainingPlan(TrainingPlanNo: Code[20])
    var
        TrainingPlan: Record "Training Plan";
    begin
        TrainingPlan.Reset();
        TrainingPlan.Get(TrainingPlanNo);
        if TrainingPlan."Approval Status" = TrainingPlan."Approval Status"::CEO then
            ApproveTrainingPlan(TrainingPlan)
        else if TrainingPlan."Approval Status" = TrainingPlan."Approval Status"::HR then
            ForwardTrainingPlanToCEOforApproval(TrainingPlan);
    end;

    local Procedure ApproveTrainingPlan(TrainingPlan: Record "Training Plan")
    var
        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        Emp: Record Employee;
        HR: Record Employee;
        RejectionComment: Text;
        TrainingCalendar: Record "Training Calender";
        TrainingPlanLine: Record "Training Plan Line";
        HumanResourcesSetup: Record "Human Resources Setup";
        PlanLineCount: Integer;
    begin
        OnbeforeApproveTrainingPlan(TrainingPlan);
        TrainingPlan.Status := TrainingPlan.Status::Closed;
        TrainingPlan."Approval Status" := TrainingPlan."Approval Status"::" ";
        TrainingPlan.Approver := '';
        TrainingPlan.Modify;
        PlanLineCount := 0;
        TrainingPlanLine.Reset();
        TrainingPlanLine.SetRange("Training Calender", TrainingPlan."Calender Code");
        TrainingPlanLine.SetRange(Status, TrainingPlanLine.Status::"Pending Approval");
        if TrainingPlanLine.FindSet() then begin
            repeat
                TrainingPlanLine.Status := TrainingPlanLine.Status::Approved;
                TrainingPlanLine.Modify(true);
                ApplyTrainingFromTrainingPlan(TrainingPlanLine);
                PlanLineCount += 1;
            until TrainingPlanLine.Next = 0;
        end;
        HumanResourcesSetup.Get();
        HR.Get(HumanResourcesSetup."Training HRO");
        Clear(Recepient);
        Recepient.Add(HR."Company E-Mail");
        Subject := 'Training Plan Approved';
        Body := 'Dear ' + Format(HR.FullName()) + ', <br><br>' +
              'Training Plan <b>' + TrainingPlan."Calender Code" + '<b> has been approved ' +
              'with ' + format(PlanLineCount) + ' training needs.' +
              ' <br><br>' + IanSoftFactory.GetHRMailFooter(true);
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnbeforeApproveTrainingPlan(TrainingPlan: Record "Training Plan")
    begin
    end;

    Procedure RejectTrainingPlan(TrainingPlanNo: Code[20])
    var
        TrainingPlan: Record "Training Plan";
        TrainingPlanLine: Record "Training Plan Line";
        HumanResourcesSetup: Record "Human Resources Setup";
        PlanLineCount: Integer;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        Emp: Record Employee;
    begin
        TrainingPlan.Reset();
        TrainingPlan.Get(TrainingPlanNo);
        OnbeforeRejectTrainingPlan(TrainingPlan);
        TrainingPlan.Status := TrainingPlan.Status::Open;
        TrainingPlan."Approval Status" := TrainingPlan."Approval Status"::" ";
        TrainingPlan.Approver := '';
        TrainingPlan.Modify;
        PlanLineCount := 0;
        TrainingPlanLine.Reset();
        TrainingPlanLine.SetRange("Training Calender", TrainingPlan."Calender Code");
        TrainingPlanLine.SetRange(Status, TrainingPlanLine.Status::"Pending Approval");
        if TrainingPlanLine.FindSet() then begin
            repeat
                TrainingPlanLine.Status := TrainingPlanLine.Status::New;
                TrainingPlanLine.Modify(true);
                PlanLineCount += 1;
            until TrainingPlanLine.Next = 0;
        end;
        HumanResourcesSetup.Get();
        Emp.Get(HumanResourcesSetup."Training HRO");
        Clear(Recepient);
        Recepient.Add(Emp."Company E-Mail");
        Subject := 'Training Plan Rejected';
        Body := 'Dear ' + Format(Emp.FullName()) + ', <br><br>' +
              'Training Plan <b>' + TrainingPlan."Calender Code" + '<b> has been rejected ' +
              'with ' + format(PlanLineCount) + ' training needs.' +
              ' <br><br>' + IanSoftFactory.GetHRMailFooter(true);
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnbeforeRejectTrainingPlan(TrainingPlan: Record "Training Plan")
    begin
    end;


    Procedure ApplyTrainingFromTrainingPlan(TrainingPlanNo: Code[20]; TrainingPlanLineNo: Integer)
    var
        TrainingPlanLine: Record "Training Plan Line";
    begin
        TrainingPlanLine.Reset();
        TrainingPlanLine.SetRange("Training Calender", TrainingPlanNo);
        TrainingPlanLine.SetRange("Line No.", TrainingPlanLineNo);
        if TrainingPlanLine.FindFirst() then begin
            if TrainingPlanLine.Status <> TrainingPlanLine.Status::Approved then
                Error('Training Plan Line is not approved');
            ApplyTrainingFromTrainingPlan(TrainingPlanLine);
        end else
            Error('Training Plan Line not found');
    end;

    local Procedure ApplyTrainingFromTrainingPlan(TrainingPlanLine: Record "Training Plan Line")
    Var
        TrainingApplication: Record "Training Application";
        TrainingApplicationb: Record "Training Application";
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        TrainingApplication.Reset();
        TrainingApplication.SetRange("Training Calender", TrainingPlanLine."Training Calender");
        TrainingApplication.SetRange("Training Plan Line No.", TrainingPlanLine."Line No.");
        if TrainingApplication.FindFirst() then begin
            if TrainingApplication.Status <> TrainingApplication.Status::New then
                exit;

            TrainingApplication.Validate("Training Calender", TrainingPlanLine."Training Calender");
            TrainingApplication.Validate("Employee No", TrainingPlanLine."Employee No.");
            TrainingApplication."Training Need Description" := TrainingPlanLine."Training Need Description";
            TrainingApplication."Training Objective" := TrainingPlanLine."Training Objective";
            TrainingApplication.Validate("Training Source", TrainingPlanLine."Training Source");
            TrainingApplication.Venue := TrainingPlanLine.Venue;
            TrainingPlanLine.CalcFields("Total Cost");
            TrainingApplication."CPD Approved Cost" := TrainingPlanLine."Total Cost";
            TrainingApplication."Start Date" := TrainingPlanLine."Expected Start Date";
            TrainingApplication."End Date" := TrainingPlanLine."Expected End Date";
            TrainingApplication.Validate("Training Category", TrainingPlanLine."Training Category");
            TrainingApplication."Training Title" := TrainingPlanLine."Training Title";
            TrainingApplication.Validate(Trainer, TrainingPlanLine.Trainer);
            TrainingApplication."Training Mode" := TrainingPlanLine."Training Mode";
            TrainingApplication."Training Plan Line No." := TrainingPlanLine."Line No.";
            TrainingApplication."Training Plan No." := TrainingPlanLine."Training Calender";
            TrainingApplication.Status := TrainingApplication.Status::New;
            TrainingApplication.Modify();
            DeleteTrainingApplicationCost(TrainingApplication);
            CopyTrainingPlanCostToApplication(TrainingPlanLine, TrainingApplication);
            TrainingPlanLine.Status := TrainingPlanLine.Status::Applied;
            TrainingPlanLine."Application No." := TrainingApplication."Application No";
            TrainingPlanLine.Modify(true);

            exit;
        end;
        TrainingApplication.Init();
        TrainingApplication.Validate("Training Calender", TrainingPlanLine."Training Calender");
        TrainingApplication.Validate("Employee No", TrainingPlanLine."Employee No.");

        TrainingApplication."Training Need Description" := TrainingPlanLine."Training Need Description";
        TrainingApplication."Training Objective" := TrainingPlanLine."Training Objective";
        TrainingApplication.Validate("Training Source", TrainingPlanLine."Training Source");
        TrainingApplication.Venue := TrainingPlanLine.Venue;
        TrainingPlanLine.CalcFields("Total Cost");
        TrainingApplication."CPD Approved Cost" := TrainingPlanLine."Total Cost";
        TrainingApplication."Start Date" := TrainingPlanLine."Expected Start Date";
        TrainingApplication."End Date" := TrainingPlanLine."Expected End Date";
        TrainingApplication.Validate("Training Category", TrainingPlanLine."Training Category");
        TrainingApplication."Training Title" := TrainingPlanLine."Training Title";
        TrainingApplication.Validate(Trainer, TrainingPlanLine.Trainer);
        TrainingApplication."Training Mode" := TrainingPlanLine."Training Mode";
        TrainingApplication."Training Plan Line No." := TrainingPlanLine."Line No.";
        TrainingApplication."Training Plan No." := TrainingPlanLine."Training Calender";
        TrainingApplication.Status := TrainingApplication.Status::New;
        TrainingApplication."Training Objective" := TrainingPlanLine."Training Objective";
        TrainingApplication.Validate("Training Source", TrainingPlanLine."Training Source");
        TrainingApplication.Venue := TrainingPlanLine.Venue;
        TrainingApplication."Start Date" := TrainingPlanLine."Expected Start Date";
        TrainingApplication."End Date" := TrainingPlanLine."Expected End Date";
        TrainingApplication.Validate("Training Category", TrainingPlanLine."Training Category");
        TrainingApplication."Training Title" := TrainingPlanLine."Training Title";
        TrainingApplication.Validate(Trainer, TrainingPlanLine.Trainer);
        TrainingApplication."Training Mode" := TrainingPlanLine."Training Mode";
        TrainingApplication."Training Plan Line No." := TrainingPlanLine."Line No.";
        TrainingApplication."Training Plan No." := TrainingPlanLine."Training Calender";
        TrainingApplication.insert(true);
        CopyTrainingPlanCostToApplication(TrainingPlanLine, TrainingApplication);
        TrainingPlanLine.Status := TrainingPlanLine.Status::Applied;
        TrainingPlanLine."Application No." := TrainingApplication."Application No";
        TrainingPlanLine.Modify(true);
        if GuiAllowed then
            if ConfirmManagement.GetResponse(StrSubstNo('Training Application %1 has been created, do you want to open it?', TrainingApplication."Application No")) then
                Page.Run(Page::"Training Application Card", TrainingApplication);
    end;

    local procedure DeleteTrainingApplicationCost(TrainingApplication: Record "Training Application")
    var
        TrainingApplicationCost: Record "Training Cost Breakdown";
    begin
        TrainingApplicationCost.Reset();
        TrainingApplicationCost.SetRange("Application No", TrainingApplication."Application No");
        if TrainingApplicationCost.FindSet() then begin
            TrainingApplicationCost.DeleteAll();
        end;
    end;

    local Procedure CopyTrainingPlanCostToApplication(TrainingPlanLine: Record "Training Plan Line"; TrainingApplication: Record "Training Application")
    var
        TrainingApplicationCost: Record "Training Cost Breakdown";
        TrainingPlanCost: Record "Training Plan Cost";
    begin
        TrainingPlanCost.Reset();
        TrainingPlanCost.SetRange("Training Calender", TrainingPlanLine."Training Calender");
        TrainingPlanCost.SetRange("Plan Line No.", TrainingPlanLine."Line No.");
        if TrainingPlanCost.FindSet() then begin
            repeat
                TrainingApplicationCost.Init();
                TrainingApplicationCost."Cost Description" := TrainingPlanCost."Cost Description";
                TrainingApplicationCost.Amount := TrainingPlanCost.Amount;
                TrainingApplicationCost."Line No" := TrainingPlanCost."Line No";
                TrainingApplicationCost."Need Line No" := TrainingPlanLine."Line No.";
                TrainingApplicationCost."Application No" := TrainingApplication."Application No";
                if not TrainingApplicationCost.Insert(true) then
                    Error('Could not insert training application cost');
            until TrainingPlanCost.Next = 0;
        end;
    end;


    Procedure SubmitTrainingEvaluation(EvaluationNo: Code[20])
    var
        TrainingEvaluation: Record "Training Evaluation";
        TrainingEvaluationLine: Record "Training Evaluation Line";
        TrainingEvaluationLineb: Record "Training Evaluation Line";
        TrainingPlanLine: Record "Training Plan Line";
        TrainingApplication: Record "Training Application";
        Attended: Boolean;
    begin
        TrainingEvaluation.Get(EvaluationNo);
        TrainingEvaluation.TestField("Training Application No.");
        if TrainingEvaluation.Attended then begin
            Attended:=true;
        TrainingEvaluationLine.Reset();
        TrainingEvaluationLine.SetRange("Evaluation No.", EvaluationNo);
        if not TrainingEvaluationLine.FindSet() then
            Error('Training Evaluation Line not found');
        end
        else
        Attended :=false;
        
        TrainingEvaluation.Status := TrainingEvaluation.Status::Submitted;
        TrainingEvaluation.Modify(true);
        TrainingApplication.Reset();
        TrainingApplication.SetRange("Application No", TrainingEvaluation."Training Application No.");
        if TrainingApplication.FindFirst() then begin
            TrainingPlanLine.Reset();
            TrainingPlanLine.SetRange("Training Calender", TrainingApplication."Training Plan No.");
            TrainingPlanLine.SetRange("Line No.", TrainingApplication."Training Plan Line No.");
            if TrainingPlanLine.FindFirst() then begin
                if Attended then
                TrainingPlanLine.Status := TrainingPlanLine.Status::Attended
                else
                TrainingPlanLine.Status := TrainingPlanLine.Status::"Not Attended";
                TrainingPlanLine.Modify(true);
            end;
        end;
        CopyTrainingEvaluationAttachmentsToEmployeeProfile(TrainingEvaluation);
    end;

    local Procedure CopyTrainingEvaluationAttachmentsToEmployeeProfile(TrainingEvaluation: Record "Training Evaluation")
    Var
        Emp: Record Employee;
        DocumentAttachment: Record "Document Attachment";
        DocumentAttachmentb: Record "Document Attachment";
    begin
        Emp.Get(TrainingEvaluation."Employee No.");
        DocumentAttachment.Reset();
        //DocumentAttachment.SetRange("Document Type", DocumentAttachment."Document Type"::"Training Evaluation");
        DocumentAttachment.SetRange("No.", TrainingEvaluation."No.");
        if DocumentAttachment.FindSet() then begin
            repeat
                DocumentAttachmentb.Init();
                DocumentAttachmentb.Copy(DocumentAttachment);
                //DocumentAttachmentb."Document Type" := DocumentAttachmentb."Document Type"::Employee;
                DocumentAttachmentb."Table ID" := Database::Employee;

                DocumentAttachmentb."No." := Emp."No.";
                DocumentAttachmentb.Insert(true);
            until DocumentAttachment.Next = 0;
        end;
    end;

}

