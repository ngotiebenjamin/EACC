codeunit 52203470 "Hr Succession Planning"
{

    trigger OnRun()
    begin
    end;

    var
        GlobalFunctions: Codeunit IanSoftFactory;
        EmployeesHR: Record Employee;

    [IntegrationEvent(false, false)]
    procedure IanOnCloseSuccessionCalendar(SuccessionCalendar: Record "Succession Calender")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeCloseSuccessionCalendar(SuccessionCalendar: Record "Succession Calender")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnAfterCLoseSuccessionCalendar(SuccessionCalendar: Record "Succession Calender")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Hr Succession Planning", 'IanOnCloseSuccessionCalendar', '', false, false)]
    local procedure IanCloseCalendar(SuccessionCalendar: Record "Succession Calender")
    begin

        IanOnBeforeCloseSuccessionCalendar(SuccessionCalendar);

        SuccessionCalendar.Validate(Closed, true);
        SuccessionCalendar."Current Period" := false;
        SuccessionCalendar."Closed On" := Today;
        SuccessionCalendar."Closed By" := UserId;
        SuccessionCalendar.Modify(true);

        IanOnAfterCLoseSuccessionCalendar(SuccessionCalendar);
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Hr Succession Planning", 'IanOnAfterCLoseSuccessionCalendar', '', false, false)]
    local procedure IanCreateNewPeriod(SuccessionCalendar: Record "Succession Calender")
    var
        TrainingCalenderVar: Record "Succession Calender";
    begin
        TrainingCalenderVar.Init;
        TrainingCalenderVar."Start Date" := CalcDate('1D', SuccessionCalendar."End Date");
        TrainingCalenderVar."End Date" := CalcDate('CY', TrainingCalenderVar."Start Date");
        TrainingCalenderVar."Opened by" := UserId;
        TrainingCalenderVar."Opened On" := Today;
        TrainingCalenderVar."Calender Code" := Format(Date2DMY(TrainingCalenderVar."Start Date", 3));
        TrainingCalenderVar."Current Period" := true;
        if TrainingCalenderVar.Insert then
            Message('%1 has been closed and %2 has been opened', SuccessionCalendar."Calender Code", TrainingCalenderVar."Calender Code");
    end;

    procedure IanCheckEmployeeQualifications(Employee: Record Employee; JobID: Code[20]): Boolean
    var
        EmployeeQualification: Record "Employee Qualification";
        JobReqSpecifications: Record "Job Req. Specifications";
        RequiredLevel : Text[50];
    begin
        EmployeeQualification.Reset();
        EmployeeQualification.SetRange("Employee No.", Employee."No.");
        if EmployeeQualification.FindSet then begin
            repeat
                JobReqSpecifications.Reset();
                JobReqSpecifications.SetRange("Job Id", JobID);
                JobReqSpecifications.SetRange("Qualification Sector", EmployeeQualification.Sector);
                JobReqSpecifications.SetRange("Education Level", EmployeeQualification.Level);
                if JobReqSpecifications.FindFirst() then
                    exit(true)
                else
                    exit(true)
            until EmployeeQualification.Next = 0;
        end;
    end;

    procedure IanCheckJobReportingLines(Employee: Record Employee; JobId: Code[20]): Boolean
    var
        HRJobs: Record "HR Jobs";
    begin
        if Employee."Job Title" = '' then
            exit(false);
        HRJobs.Get(Employee."Job Title");
        if JobId = HRJobs."Position Reporting to" then
            exit(true)
        else
            exit(false);
    end;

    procedure IanCheckEmployeeGrades(Employee: Record Employee; Grade: Code[20]; JobId: Code[20]): Boolean
    var
        HRJobs: Record "HR Jobs";
    begin
        HRJobs.Get(JobId);
        if Employee.Grade = HRJobs.Grade then
            exit(true)
        else
            exit(false);
    end;

    procedure IanCheckEmployeeServicePeriod(Employee: Record Employee): Boolean
    var
        HumanResourcesSetup: Record "Human Resources Setup";
    begin
        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField("Succession Period");

        if CalcDate(HumanResourcesSetup."Succession Period", Employee."Employment Date") < Today then
            exit(true)
        else
            exit(false);
    end;

    procedure IanCheckEmployeePerfomance(Employee: Record Employee): Boolean
    var
        AppraisalHeader: array[2] of Record "Appraisal Header";
        AppraisalNo: Code[20];
        IsFirstPassed: Boolean;
        IsSecondPast: Boolean;
        EvaluatedFirstScore: Integer;
        EvaluatedSecondScore: Integer;
    begin
        AppraisalHeader[2].Reset();
        AppraisalHeader[2].SetRange("Employee No", Employee."No.");
        AppraisalHeader[2].SetRange("Is Long Term", true);
        AppraisalHeader[2].SetCurrentKey("Appraisal No");
        AppraisalHeader[2].SetAscending("Appraisal No", true);
        if AppraisalHeader[2].FindLast then
            if Evaluate(EvaluatedFirstScore, AppraisalHeader[2]."Overall Score") then
                if EvaluatedFirstScore <= 2 then
                    IsFirstPassed := true;

        AppraisalNo := AppraisalHeader[2]."Appraisal No";


        AppraisalHeader[1].Reset();
        AppraisalHeader[1].SetRange("Employee No", Employee."No.");
        AppraisalHeader[1].SetFilter("Appraisal No", '<>%1', AppraisalNo);
        AppraisalHeader[1].SetRange("Is Long Term", true);
        AppraisalHeader[1].SetCurrentKey("Appraisal No");
        AppraisalHeader[1].SetAscending("Appraisal No", true);
        if AppraisalHeader[1].FindLast then
            if Evaluate(EvaluatedSecondScore, AppraisalHeader[1]."Overall Score") then
                if EvaluatedSecondScore <= 2 then
                    IsSecondPast := true;


        exit(IsFirstPassed and IsSecondPast);
    end;

    procedure IanCheckEmployeeHasRunningDisciplinary(Employee: Record Employee): Boolean
    var
        DisciplinaryHeader: Record "Disciplinary Case Header";
    begin
        DisciplinaryHeader.Reset();
        DisciplinaryHeader.SetRange("Employee No", Employee."No.");
        DisciplinaryHeader.SetRange(Status, DisciplinaryHeader.Status::New);
        if DisciplinaryHeader.FindFirst() then
            exit(true)
        else
            exit(false);
    end;

    procedure IanCheckEmployeeHasExit(Employee: Record Employee): Boolean
    var
        EmployeeExit: Record "Employee Exit";
    begin
        EmployeeExit.Reset();
        EmployeeExit.SetRange("Employee No", Employee."No.");
        EmployeeExit.SetFilter(Status, '%1|%2', EmployeeExit.Status::New, EmployeeExit.Status::"Pending Approval");
        if EmployeeExit.FindFirst() then
            exit(true)
        else
            exit(false);
    end;

    procedure IanRunThroughEmployees(JobSuccessionHeader: Record "Job Succession Header")
    var
        Employee: Record Employee;
        JobSuccessionLines: Record "Job Succession Lines";
        ProgressWindow: Dialog;
        NextEmployeesinLine: Record "Next Employees in Line";
        Qualified: Boolean;
        ReportsTo: Boolean;
        HasGrade: Boolean;
        ServicePeriod: Boolean;
        Perfomance: Boolean;
        Disciplinary: Boolean;
        ExitRequest: Boolean;
    begin
        JobSuccessionLines.Reset();
        JobSuccessionLines.SetRange("Succession No", JobSuccessionHeader."Succession No");
        if JobSuccessionLines.FindSet then
            JobSuccessionLines.DeleteAll;

        NextEmployeesinLine.Reset();
        NextEmployeesinLine.SetRange("Succession No", JobSuccessionHeader."Succession No");
        if NextEmployeesinLine.FindSet then
            NextEmployeesinLine.DeleteAll;

        Employee.Reset();
        Employee.SetRange(Status, Employee.Status::Active);
        Employee.SetRange("Type of Employee", Employee."Type of Employee"::Contract);
        Employee.SetFilter("Employment Date", '<>%1', 0D);
        if Employee.FindFirst() then begin
            ProgressWindow.Open('Processing for : #1##############');
            repeat
                Qualified := false;
                ReportsTo := false;
                ServicePeriod := false;
                Perfomance := false;
                Disciplinary := false;
                ExitRequest := false;
                ProgressWindow.Update(1, Employee."Full Name");
                Qualified := IanCheckEmployeeQualifications(Employee, JobSuccessionHeader."Job Code");
                ReportsTo := IanCheckJobReportingLines(Employee, JobSuccessionHeader."Job Code");
                ServicePeriod := IanCheckEmployeeServicePeriod(Employee);
                HasGrade := IanCheckEmployeeGrades(Employee, JobSuccessionHeader.Grade, JobSuccessionHeader."Job Code");
                //Perfomance:=IanCheckEmployeePerfomance(Employee);
                Disciplinary := IanCheckEmployeeHasRunningDisciplinary(Employee);
                ExitRequest := IanCheckEmployeeHasExit(Employee);
                if Qualified and ReportsTo and ServicePeriod and HasGrade and not Disciplinary and not ExitRequest then begin
                    JobSuccessionLines.Init;
                    JobSuccessionLines."Succession No" := JobSuccessionHeader."Succession No";
                    JobSuccessionLines."Employee No" := Employee."No.";
                    JobSuccessionLines."Employee Name" := Employee.FullName();
                    JobSuccessionLines."Has Grade" := JobSuccessionLines."Has Grade"::Yes;
                    JobSuccessionLines."Has Qualifications" := JobSuccessionLines."Has Qualifications"::Yes;
                    JobSuccessionLines."Reporting To Position" := JobSuccessionLines."Reporting To Position"::Yes;
                    JobSuccessionLines."Service Period Attained" := JobSuccessionLines."Service Period Attained"::Yes;
                    JobSuccessionLines."Perfomance Rating Attained" := JobSuccessionLines."Perfomance Rating Attained"::Yes;
                    JobSuccessionLines."Has Running Disciplinary" := JobSuccessionLines."Has Running Disciplinary"::No;
                    JobSuccessionLines."Raised Resignation" := JobSuccessionLines."Raised Resignation"::No;
                    JobSuccessionLines.Insert;
                end else begin
                    if IanCheckJobReportingLines(Employee, JobSuccessionHeader."Job Code") then begin
                        NextEmployeesinLine.Init;
                        NextEmployeesinLine."Succession No" := JobSuccessionHeader."Succession No";
                        NextEmployeesinLine."Reporting To Position" := NextEmployeesinLine."Reporting To Position"::Yes;
                        NextEmployeesinLine."Employee No" := Employee."No.";
                        NextEmployeesinLine."Employee Name" := Employee.FullName();
                        NextEmployeesinLine."Reporting To Position" := NextEmployeesinLine."Reporting To Position"::Yes;
                        NextEmployeesinLine."Job Code" := Employee."Job Title";
                        NextEmployeesinLine."Job Title" := Employee."Job Description";
                        if IanCheckEmployeeGrades(Employee, JobSuccessionHeader.Grade, JobSuccessionHeader."Job Code") then
                            NextEmployeesinLine."Has Grade" := NextEmployeesinLine."Has Grade"::Yes
                        else
                            NextEmployeesinLine."Has Grade" := NextEmployeesinLine."Has Grade"::No;
                        if IanCheckEmployeeQualifications(Employee, JobSuccessionHeader."Job Code") then
                            NextEmployeesinLine."Has Qualifications" := NextEmployeesinLine."Has Qualifications"::Yes
                        else
                            NextEmployeesinLine."Has Qualifications" := NextEmployeesinLine."Has Qualifications"::No;
                        if IanCheckEmployeeServicePeriod(Employee) then
                            NextEmployeesinLine."Service Period Attained" := NextEmployeesinLine."Service Period Attained"::Yes
                        else
                            NextEmployeesinLine."Service Period Attained" := NextEmployeesinLine."Service Period Attained"::No;
                        if IanCheckEmployeePerfomance(Employee) then
                            NextEmployeesinLine."Perfomance Rating Attained" := NextEmployeesinLine."Perfomance Rating Attained"::Yes
                        else
                            NextEmployeesinLine."Perfomance Rating Attained" := NextEmployeesinLine."Perfomance Rating Attained"::No;
                        if not IanCheckEmployeeHasRunningDisciplinary(Employee) then
                            NextEmployeesinLine."Has Running Disciplinary" := NextEmployeesinLine."Has Running Disciplinary"::No
                        else
                            NextEmployeesinLine."Has Running Disciplinary" := NextEmployeesinLine."Has Running Disciplinary"::Yes;
                        if not IanCheckEmployeeHasExit(Employee) then
                            NextEmployeesinLine."Raised Resignation" := NextEmployeesinLine."Raised Resignation"::No
                        else
                            NextEmployeesinLine."Raised Resignation" := NextEmployeesinLine."Raised Resignation"::Yes;
                        NextEmployeesinLine.Insert;
                    end;
                end;
            until Employee.Next = 0;
            ProgressWindow.Close;
        end;
    end;

    procedure IanInitiateEvaluation(JobSuccessionLines: Record "Job Succession Lines")
    var
        SuccessionEvaluationQuestion: Record "Succession Evaluation Question";
        SuccessionEvaluation: Record "Succession Evaluation";
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
    begin
        //JobSuccessionLines.TESTFIELD("Evaluation Status",JobSuccessionLines."Evaluation Status"::New);

        SuccessionEvaluationQuestion.Reset();
        if SuccessionEvaluationQuestion.FindSet then begin
            repeat
                HumanResourcesSetup.Get;
                HumanResourcesSetup.TestField("Succession Evaluation Nos.");
                SuccessionEvaluation.Init;
                SuccessionEvaluation."Evaluation No" := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Employee Induction Nos.", Today, true);
                SuccessionEvaluation."Succession No" := JobSuccessionLines."Succession No";
                SuccessionEvaluation."Employee No" := JobSuccessionLines."Employee No";
                SuccessionEvaluation."Employee Name" := JobSuccessionLines."Employee Name";
                SuccessionEvaluation.Question := SuccessionEvaluationQuestion.Question;
                SuccessionEvaluation."Maximum Score" := SuccessionEvaluationQuestion."Prefered Answer";
                SuccessionEvaluation."Candidate Status" := SuccessionEvaluation."Candidate Status"::"In Progress";
                SuccessionEvaluation.Insert;
            until SuccessionEvaluationQuestion.Next = 0;
        end;

        JobSuccessionLines."Evaluation Status" := JobSuccessionLines."Evaluation Status"::Initialized;
        JobSuccessionLines.Modify;
    end;

    //[Scope('Personalization')]
    procedure IanSubmitSuccessionPlanningCandidate(SuccessionNo: Code[20]; EmployeeNo: Code[20])
    var
        SuccessionEvaluation: Record "Succession Evaluation";
    begin
        SuccessionEvaluation.Reset();
        SuccessionEvaluation.SetRange("Succession No", SuccessionNo);
        SuccessionEvaluation.SetRange("Employee No", EmployeeNo);
        if SuccessionEvaluation.FindSet then begin
            repeat
                //SuccessionEvaluation.TESTFIELD(Answer);
                SuccessionEvaluation."Candidate Status" := SuccessionEvaluation."Candidate Status"::Submited;
                SuccessionEvaluation.Modify;
            until SuccessionEvaluation.Next = 0;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSubmitSuccessionPlanningEvaluator(SuccessionNo: Code[20]; EmployeeNo: Code[20])
    var
        SuccessionEvaluation: Record "Succession Evaluation";
    begin
        SuccessionEvaluation.Reset();
        SuccessionEvaluation.SetRange("Succession No", SuccessionNo);
        SuccessionEvaluation.SetRange("Employee No", EmployeeNo);
        if SuccessionEvaluation.FindSet then begin
            repeat
                SuccessionEvaluation.TestField(Answer);
                SuccessionEvaluation."Evaluator Status" := SuccessionEvaluation."Evaluator Status";
                SuccessionEvaluation.Modify;
            until SuccessionEvaluation.Next = 0;
        end;
    end;

    procedure IanGenerateSuccessionAcceptanceEntries(JobSuccessionLines: Record "Job Succession Lines")
    var
        SuccessionAcceptanceEntries: array[2] of Record "Succession Acceptance Entries";
        Employee: Record Employee;
        SenderName: Text;
        SenderAddress: Text;
        Recipient: List of [Text];
        Body: Text;
        Subject: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        JobSuccessionHeader: Record "Job Succession Header";
    begin
        SuccessionAcceptanceEntries[1].Init;
        SuccessionAcceptanceEntries[1]."Succession No" := JobSuccessionLines."Succession No";
        SuccessionAcceptanceEntries[1]."Employee No" := JobSuccessionLines."Employee No";
        SuccessionAcceptanceEntries[1]."Employee Name" := JobSuccessionLines."Employee Name";
        SuccessionAcceptanceEntries[1].Status := SuccessionAcceptanceEntries[1].Status::New;
        JobSuccessionHeader.Reset();
        JobSuccessionHeader.Get(JobSuccessionLines."Succession No");
        SuccessionAcceptanceEntries[1]."Succession Job" := JobSuccessionHeader."Job Title";
        SuccessionAcceptanceEntries[2].Reset();
        SuccessionAcceptanceEntries[2].SetCurrentKey("Line No");
        SuccessionAcceptanceEntries[2].SetAscending("Line No", true);
        if SuccessionAcceptanceEntries[2].FindLast then
            SuccessionAcceptanceEntries[1]."Line No" := 1
        else
            SuccessionAcceptanceEntries[1]."Line No" := SuccessionAcceptanceEntries[2]."Line No" + 1;
        if SuccessionAcceptanceEntries[1].Insert then begin
            Employee.Get(JobSuccessionLines."Employee No");
            Recipient.Add(Employee."Company E-Mail");
            Subject := 'Succession Planning Acceptance';
            Body := 'Hello ' + Format(Employee."Last Name") +
                  '<br><br> You have been invited for a succession process of ' + Format(JobSuccessionHeader."Job Title") +
                  '<br> Kindly log in to Employee Self Service portal and either accept or decline the invite ' +
                  '<br><br> Regards<br>Human Resources';
            IanSoftFactory.IanSendEmailWithoutAttachement(Recipient, Subject, Body);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanAcceptSuccessionPlaning(EmpNo: Code[20]; LineNo: Integer)
    var
        SuccessionAcceptanceEntries: Record "Succession Acceptance Entries";
        JobSuccessionLines: Record "Job Succession Lines";
    begin
        SuccessionAcceptanceEntries.Reset();
        SuccessionAcceptanceEntries.SetRange("Line No", LineNo);
        SuccessionAcceptanceEntries.SetRange("Employee No", EmpNo);
        if SuccessionAcceptanceEntries.FindFirst() then begin
            SuccessionAcceptanceEntries.Status := SuccessionAcceptanceEntries.Status::Accepted;
            if SuccessionAcceptanceEntries.Modify then begin
                JobSuccessionLines.Reset();
                JobSuccessionLines.SetRange("Succession No", SuccessionAcceptanceEntries."Succession No");
                JobSuccessionLines.SetRange("Employee No", EmpNo);
                if JobSuccessionLines.FindFirst() then
                    IanInitiateEvaluation(JobSuccessionLines);
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanRejectSuccessionPlaning(EmpNo: Code[20]; LineNo: Integer)
    var
        SuccessionAcceptanceEntries: Record "Succession Acceptance Entries";
        JobSuccessionLines: Record "Job Succession Lines";
    begin
        SuccessionAcceptanceEntries.Reset();
        SuccessionAcceptanceEntries.SetRange("Line No", LineNo);
        SuccessionAcceptanceEntries.SetRange("Employee No", EmpNo);
        if SuccessionAcceptanceEntries.FindFirst() then begin
            SuccessionAcceptanceEntries.Status := SuccessionAcceptanceEntries.Status::Accepted;
            SuccessionAcceptanceEntries.Modify;
        end;
    end;

    procedure IanCalculateScores(EmpNo: Code[20]; SuccessionNo: Code[20])
    var
        SuccessionEvaluation: Record "Succession Evaluation";
        SuccessionEvaluationQuestion: Record "Succession Evaluation Question";
        JobSuccessionLines: Record "Job Succession Lines";
        TotalNoOfQuestions: Integer;
        CorrectQuestions: Integer;
        Score: Decimal;
        SuccessionRecomendations: Record "Succession Recomendations";
    begin
        SuccessionEvaluation.Reset();
        SuccessionEvaluation.SetRange("Employee No", EmpNo);
        SuccessionEvaluation.SetRange("Succession No", SuccessionNo);
        if SuccessionEvaluation.FindFirst() then begin
            CorrectQuestions := 0;
            repeat
                SuccessionEvaluationQuestion.Reset();
                SuccessionEvaluationQuestion.SetRange(Question, SuccessionEvaluation.Question);
                if SuccessionEvaluationQuestion.FindFirst() then
                    if SuccessionEvaluationQuestion."Prefered Answer" = SuccessionEvaluation.Answer then
                        CorrectQuestions += 1;
            until SuccessionEvaluation.Next = 0;
        end;

        SuccessionEvaluationQuestion.Reset();
        if SuccessionEvaluationQuestion.FindSet then
            TotalNoOfQuestions := SuccessionEvaluationQuestion.Count;

        Score := 0;


        Score := (CorrectQuestions / TotalNoOfQuestions) * 100;

        JobSuccessionLines.Reset();
        JobSuccessionLines.SetRange("Employee No", EmpNo);
        JobSuccessionLines.SetRange("Succession No", SuccessionNo);
        if JobSuccessionLines.FindFirst() then begin
            JobSuccessionLines.Marks := Score;
            JobSuccessionLines.Recomendation := IanGetRating(Score);
            JobSuccessionLines.Modify;
        end;
    end;

    local procedure IanGetRating(RatingParam: Decimal): Text
    var
        SuccessionRecomendations: Record "Succession Recomendations";
    begin
        SuccessionRecomendations.Reset();
        SuccessionRecomendations.SetCurrentKey("Line No");
        SuccessionRecomendations.SetAscending("Line No", true);
        if SuccessionRecomendations.FindFirst() then begin
            repeat
                if ((RatingParam >= SuccessionRecomendations."Lower Limit") and (RatingParam <= SuccessionRecomendations."Upper Limit")) then
                    exit(SuccessionRecomendations.Recomendation);
            until SuccessionRecomendations.Next = 0;
        end;
    end;

    local procedure "*******************Goal Setting***************"()
    begin
    end;

    //[Scope('Personalization')]
    procedure IanSendGoalSettingForApproval(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        AppraisalHeader: Record "Succession Appraisal Header";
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
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            AppraisalHeader."Goal Setting Status" := AppraisalHeader."Goal Setting Status"::Closed;
            AppraisalHeader."MY Appraisal Status" := AppraisalHeader."EY Appraisal Status"::Closed;
            AppraisalHeader."EY Appraisal Status" := AppraisalHeader."EY Appraisal Status"::"Appraisee Level";
            if AppraisalHeader.Modify(true) then begin
                if SendEmail then begin
                    EmployeeAppraisalKRAs.Reset();
                    EmployeeAppraisalKRAs.SetRange("Appraisal No", AppraisalNo);
                    EmployeeAppraisalKRAs.SetRange("Employee No", EmployeeNo);
                    EmployeeAppraisalKRAs.SetFilter(KRA, '<>%1', '');
                    if not EmployeeAppraisalKRAs.FindFirst() then
                        Error('You cannot submit blank objectives');

                    if Employee.Get(AppraisalHeader."Supervisor No") then begin
                        Recepient.Add(Employee."Company E-Mail");
                        Subject := 'Goal Setting Approval';
                        Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Employee Name") +
                              ' has sent their appraisal goal setting for approval. <br>Kindly follow the Link below to approve: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                    if Employee.Get(AppraisalHeader."Employee No") then begin
                        Recepient.add(Employee."Company E-Mail");
                        if AppraisalHeader."Is Long Term" then
                            Subject := 'Annual objective Setting Approval';
                        if AppraisalHeader."Is Short Term" then
                            Subject := 'Short term Setting Approval';
                        if AppraisalHeader."Is Perfomance Improvement" then
                            Subject := 'Goal Setting Approval';
                        if AppraisalHeader."New Employee" then
                            Subject := 'Probation objective Setting Approval';
                        Body := 'Dear ' + Format(AppraisalHeader."Employee Name") +
                              '<br> You have successfully submited your objective setting to ' + Format(AppraisalHeader."Supervisor Name") +
                              ' for approval <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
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
        AppraisalHeader: Record "Succession Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            AppraisalHeader."EY Appraisal Status" := AppraisalHeader."EY Appraisal Status"::"Supervisor Level";
            AppraisalHeader."MY Appraisal Status" := AppraisalHeader."MY Appraisal Status"::Closed;
            if AppraisalHeader.Modify(true) then begin
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Supervisor No") then begin
                        Recepient.Add(EmployeesHR."Company E-Mail");
                        if AppraisalHeader."New Employee" then begin
                            Subject := 'Probation Appraisal';
                            Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Employee Name") +
                                ' has sent their probation appraisal for approval. <br>Kindly follow the Link below to approve: <br>' +
                                Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        end;
                        if AppraisalHeader."Is Perfomance Improvement" then begin
                            Subject := 'Perfomance Improvement Appraisal';
                            Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Employee Name") +
                                ' has sent their Perfomance appraisal for approval. <br>Kindly follow the Link below to approve: <br>' +
                                Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        end;
                        if AppraisalHeader."Is Short Term" then begin
                            Subject := 'Short term appraisal';
                            Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Employee Name") +
                                ' has sent their short term appraisal for approval. <br>Kindly follow the Link below to approve: <br>' +
                                Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        end;
                        if AppraisalHeader."Is Long Term" then begin
                            Subject := 'End Year Appraisal Approval';
                            Body := 'Dear ' + Format(AppraisalHeader."Supervisor Name") + ' <br><br>' + Format(AppraisalHeader."Employee Name") +
                                  ' has sent their End Year appraisal for approval. <br>Kindly follow the Link below to approve: <br>' +
                                  Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        end;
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
                                ' for assesment <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        end;
                        if AppraisalHeader."Is Short Term" then begin
                            Subject := 'Short term appraisal';
                            Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' +
                                ' You have successfully submitted your appraisal to ' + Format(AppraisalHeader."Supervisor Name") +
                                ' for assesment <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        end;
                        if AppraisalHeader."Is Long Term" then begin
                            Subject := 'End Year Appraisal Approval';
                            Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' +
                                  ' You have successfully submitted your appraisal to ' + Format(AppraisalHeader."Supervisor Name") +
                                  ' for assesment <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        end;
                        GlobalFunctions.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendEYAppraisaBackToAppraisee(AppraisalNo: Code[20]; EmployeeNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text; RejectionComments: Text): Boolean
    var
        AppraisalHeader: Record "Succession Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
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
        AppraisalHeader: Record "Succession Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            if AppraisalHeader."New Employee" then begin
                if AppraisalHeader."Succession Recomended Action" in [AppraisalHeader."Succession Recomended Action"::" "] then
                    Error('You have to specify a recommended action');
            end;
            AppraisalHeader."EY Appraisal Status" := AppraisalHeader."EY Appraisal Status"::"Supervisor Two";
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
        AppraisalHeader: Record "Succession Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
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
        AppraisalHeader: Record "Succession Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        EmployeeAppraisalKPIs: Record "Employee Appraisal KPIs";
        EmployeeAppraisalBehaviour: Record "Employee Appraisal Behaviour";
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            AppraisalHeader."EY Appraisal Status" := AppraisalHeader."EY Appraisal Status"::"Agreement Level";
            if AppraisalHeader.Modify(true) then begin
                // EmployeeAppraisalKPIs.Reset();
                // EmployeeAppraisalKPIs.SetRange("Appraisal No", AppraisalHeader."Appraisal No");
                // EmployeeAppraisalKPIs.SetRange("Employee No", AppraisalHeader."Employee No");
                // if EmployeeAppraisalKPIs.FindSet then begin
                //     repeat
                //         EmployeeAppraisalKPIs.Agree := true;
                //         EmployeeAppraisalKPIs.Modify(true);
                //     until EmployeeAppraisalKPIs.Next = 0;
                // end;
                // EmployeeAppraisalBehaviour.Reset();
                // EmployeeAppraisalBehaviour.SetRange("Appraisal Code", AppraisalHeader."Appraisal No");
                // EmployeeAppraisalBehaviour.SetRange("Employee No", AppraisalHeader."Employee No");
                // if EmployeeAppraisalBehaviour.FindSet then begin
                //     repeat
                //         EmployeeAppraisalBehaviour.Agree := true;
                //         EmployeeAppraisalBehaviour.Modify(true);
                //     until EmployeeAppraisalBehaviour.Next = 0;
                // end;
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Employee No") then begin
                        Recepient.Add(EmployeesHR."Company E-Mail");
                        Subject := 'End Year Appraisal Agreement';
                        Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor Name") +
                              ' has sent your End Year appraisal for period : ' + Format(AppraisalHeader."Appraisal Period") +
                              ' to agreement level;<br> Please avail yourself as soon as possible to complete this process' +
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
        AppraisalHeader: Record "Succession Appraisal Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        EmployeeAppraisalKRAs: Record "Employee Appraisal KRAs";
    begin
        SendEmail := true;
        if AppraisalHeader.Get(AppraisalNo, EmployeeNo) then begin
            if AppraisalHeader."New Employee" then begin
                if AppraisalHeader."Succession Recomended Action" in [AppraisalHeader."Succession Recomended Action"::" "] then
                    Error('You have to specify a recommended action');
            end;
            AppraisalHeader."EY Appraisal Status" := AppraisalHeader."EY Appraisal Status"::Closed;
            AppraisalHeader.TestField("Supervisor Two Comments");
            if AppraisalHeader.Modify(true) then begin
                if SendEmail then begin
                    if EmployeesHR.Get(AppraisalHeader."Employee No") then begin
                        Recepient.Add(EmployeesHR."Company E-Mail");
                        if AppraisalHeader."Is Long Term" then begin
                            Subject := 'End Year Appraisal Approval';
                            Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor[2] Name") +
                                  ' has approved your End Year appraisal for period : ' + Format(AppraisalHeader."Appraisal Period") +
                                  ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        end;
                        if AppraisalHeader."Is Short Term" then begin
                            Subject := ' Appraisal Approval';
                            Body := 'Dear ' + Format(AppraisalHeader."Employee Name") + ' <br><br>' + Format(AppraisalHeader."Supervisor[2] Name") +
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
        end;
    end;
}

