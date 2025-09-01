codeunit 52203431 "Automatic Appraisal Reminders"
{

    trigger OnRun()
    var
        IansoftFactory: Codeunit IanSoftFactory;
    begin
        Employee.Reset();
        Employee.SetRange(Status, Employee.Status::Active);
        Employee.SetRange("Probation Status", Employee."Probation Status"::"On Probation");
        if Employee.FindSet then begin
            repeat
                IanSendFinalRemiderForAppraisal(Employee."No.");
                IanSendFinalRemiderForObjectiveSetting(Employee."No.");
                IanSendFirstRemiderForAppraisal(Employee."No.");
                IanSendFirstRemiderForObjectiveSetting(Employee."No.");
                IanSendFinalRemiderForAppraisalIfNotDone(Employee."No.");
            until Employee.Next = 0;
        end;

        Employee.Reset();
        Employee.SetRange(Status, Employee.Status::Active);
        if Employee.FindSet then begin
            repeat
                IanSendFirstRemiderForEndofProbation(Employee."No.");
            until Employee.Next = 0;
        end;
    end;

    var
        Employee: Record Employee;
        AppraisalHeader: Record "Appraisal Header";
        UserSetup: Record "User Setup";

    local procedure IanSendFirstRemiderForObjectiveSetting(EmpNo: Code[20])
    var
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAdress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        HrNotificationSetup: Record "Hr Notification Setup";
        IsObjectiveSet: Boolean;
    begin
        if Employee.Get(EmpNo) then begin
            IsObjectiveSet := IanCheckIfObjectiveIsSet(EmpNo);
            if HrNotificationSetup.Get then begin
                if Format(HrNotificationSetup."Probation Objective Reminder") <> '' then begin
                    if CalcDate(HrNotificationSetup."Probation Objective Reminder", Employee."Employment Date") = Today then //Employee."End of Probation Period" THEN
                      begin
                        Recepient.Add(Employee."Company E-Mail");
                        Subject := 'Objective Setting';
                        Body := 'Dear ' + Employee."First Name" + '<br><br> This is a reminder to Set your probation objectives within the next 14 Days. Contact HR for any clarifications' +
                              ' <br>HR';

                        UserSetup.Reset();
                        UserSetup.SetRange("Perfomance Management", true);
                        if UserSetup.FindSet then begin
                            repeat
                                Recepient.Add(UserSetup."E-Mail");
                            until UserSetup.Next = 0;
                        end;
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    local procedure IanCheckIfObjectiveIsSet(EmpNo: Code[20]): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
    begin
        AppraisalHeader.Reset();
        AppraisalHeader.SetRange("Employee No", EmpNo);
        AppraisalHeader.SetRange("New Employee", true);
        exit(AppraisalHeader.FindFirst);
    end;

    local procedure IanSendFinalRemiderForObjectiveSetting(EmpNo: Code[20])
    var
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAdress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        HrNotificationSetup: Record "Hr Notification Setup";
        IsObjectiveSet: Boolean;
        UserSetup: Record "User Setup";
    begin
        if Employee.Get(EmpNo) then begin
            IsObjectiveSet := IanCheckIfObjectiveIsApproved(EmpNo);
            if HrNotificationSetup.Get then begin
                if Format(HrNotificationSetup."Probation Objective Final") <> '' then begin
                    if CalcDate(HrNotificationSetup."Probation Objective Final", Employee."Employment Date") = Today then begin
                        Recepient.Add(Employee."Company E-Mail");
                        Subject := 'Objective Setting';
                        Body := 'Dear ' + Employee."First Name" + '<br><br> This is a reminder to Set your probation objectives within the next 7 Days.<br> Contact HR for any clarifications<br>' +
                              '<br>Ignore if you have completed' +
                              ' <br>HR';
                        UserSetup.Reset();
                        UserSetup.SetRange("Perfomance Management", true);
                        if UserSetup.FindSet then begin
                            repeat
                                Recepient.Add(UserSetup."E-Mail");
                            until UserSetup.Next = 0;
                        end;
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    local procedure IanCheckIfObjectiveIsApproved(EmpNo: Code[20]): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
    begin
        AppraisalHeader.Reset();
        AppraisalHeader.SetRange("Employee No", EmpNo);
        AppraisalHeader.SetRange("New Employee", true);
        AppraisalHeader.SetRange("Goal Setting Status", AppraisalHeader."Goal Setting Status"::Approved);
        exit(AppraisalHeader.FindFirst);
    end;

    local procedure IanSendFirstRemiderForAppraisal(EmpNo: Code[20])
    var
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAdress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        HrNotificationSetup: Record "Hr Notification Setup";
        IsObjectiveSet: Boolean;
        UserSetup: Record "User Setup";
    begin
        if Employee.Get(EmpNo) then begin
            IsObjectiveSet := IanCheckIfAppraisalIsSet(EmpNo);
            if HrNotificationSetup.Get then begin
                if Format(HrNotificationSetup."Probation Appraisal Reminder") <> '' then begin
                    if CalcDate(HrNotificationSetup."Probation Appraisal Reminder", Today) = Employee."End of Probation Period" then begin
                        Recepient.Add(Employee."Company E-Mail");
                        Subject := 'Objective Setting';
                        Body := 'Dear ' + Employee."First Name" + '<br><br> Please note that your probation appraisal is due in the next 14 Days.<br><br>' +
                              'Kindly liaise with your line Manager for Post Probation Review.' +
                              ' <br>HR';
                        UserSetup.Reset();
                        UserSetup.SetRange("Perfomance Management", true);
                        if UserSetup.FindSet then begin
                            repeat
                                Recepient.Add(UserSetup."E-Mail");
                            until UserSetup.Next = 0;
                        end;
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    local procedure IanCheckIfAppraisalIsSet(EmpNo: Code[20]): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
    begin
        AppraisalHeader.Reset();
        AppraisalHeader.SetRange("Employee No", EmpNo);
        AppraisalHeader.SetRange("New Employee", true);
        AppraisalHeader.SetFilter("Goal Setting Status", '=%1', AppraisalHeader."Goal Setting Status"::Approved);
        exit(AppraisalHeader.FindFirst);
    end;

    local procedure IanSendFinalRemiderForAppraisal(EmpNo: Code[20])
    var
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAdress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        HrNotificationSetup: Record "Hr Notification Setup";
        IsObjectiveSet: Boolean;
    begin
        if Employee.Get(EmpNo) then begin
            IsObjectiveSet := IanCheckIfAppraisalIsSet(EmpNo);
            if HrNotificationSetup.Get then begin
                if Format(HrNotificationSetup."Probation Appraisal Final") <> '' then begin
                    if CalcDate(HrNotificationSetup."Probation Appraisal Final", Today) = Employee."End of Probation Period" then begin
                        Recepient.Add(Employee."Company E-Mail");
                        Subject := 'Objective Setting';
                        Body := 'Hello!<br><br> Please note that your probation appraisal is due in the next 7 Days. ' +
                              'Kindly liaise with your line Manager for Post Probation Review. <br>' +
                              ' Kindly ignore if you have already completed the process<br>HR';
                        UserSetup.Reset();
                        UserSetup.SetRange("Perfomance Management", true);
                        if UserSetup.FindSet then begin
                            repeat
                                Recepient.Add(UserSetup."E-Mail");
                            until UserSetup.Next = 0;
                        end;
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    local procedure IanCheckIfAppraisalIsApproved(EmpNo: Code[20]): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
    begin
        AppraisalHeader.Reset();
        AppraisalHeader.SetRange("Employee No", EmpNo);
        AppraisalHeader.SetRange("New Employee", true);
        AppraisalHeader.SetFilter("EY Appraisal Status", '=%1|=%2|=%3|=%4', AppraisalHeader."EY Appraisal Status"::"Supervisor Level",
                                                                          AppraisalHeader."EY Appraisal Status"::"Agreement Level",
                                                                          AppraisalHeader."EY Appraisal Status"::"Supervisor Two",
                                                                          AppraisalHeader."EY Appraisal Status"::Closed);
        exit(AppraisalHeader.FindFirst);
    end;

    local procedure IanSendFirstRemiderForEndofProbation(EmpNo: Code[20])
    var
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAdress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        HrNotificationSetup: Record "Hr Notification Setup";
        IsObjectiveSet: Boolean;
    begin
        if Employee.Get(EmpNo) then begin
            if Today = Employee."End of Probation Period" then begin
                Recepient.Add(Employee."Company E-Mail");
                Subject := 'End of probation period reminder';
                Body := 'Hello! ' + Format(Employee."Full Name") +
                      '<br><br> This to remind you that your probation is ending as at ' + Format(Employee."End of Probation Period") +
                      ' <br>HR';
                IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
            end;
        end;
    end;

    local procedure IanCheckIfAppraisalIsNotSetFinal(EmpNo: Code[20]): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
    begin
        AppraisalHeader.Reset();
        AppraisalHeader.SetRange("Employee No", EmpNo);
        AppraisalHeader.SetRange("New Employee", true);
        AppraisalHeader.SetFilter("Goal Setting Status", '=%1', AppraisalHeader."Goal Setting Status"::Approved);
        AppraisalHeader.SetFilter("EY Appraisal Status", '=%1', AppraisalHeader."EY Appraisal Status"::"Appraisee Level");
        exit(AppraisalHeader.FindFirst);
    end;

    local procedure IanSendFinalRemiderForAppraisalIfNotDone(EmpNo: Code[20])
    var
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAdress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        HrNotificationSetup: Record "Hr Notification Setup";
        IsObjectiveSet: Boolean;
    begin
        if Employee.Get(EmpNo) then begin
            IsObjectiveSet := IanCheckIfAppraisalIsNotSetFinal(EmpNo);
            if HrNotificationSetup.Get then begin
                if Format(HrNotificationSetup."Probation Appraisal Final") <> '' then begin
                    if IsObjectiveSet then begin
                        if CalcDate(HrNotificationSetup."Probation Due", Today) = Employee."End of Probation Period" then begin
                            Recepient.Add(Employee."Company E-Mail");
                            Subject := 'Objective Setting';
                            Body := 'Hello!<br><br> Please note that your probation appraisal is due in the next 5 Days. ' +
                                  'Kindly liaise with your line Manager for Post Probation Review. <br><br>HR';
                            IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                        end;
                    end;
                end;
            end;
        end;
    end;
}

