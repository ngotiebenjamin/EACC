codeunit 52203456 "Hr Induction Management"
{

    trigger OnRun()
    begin
        Message(Format(IanIsThereNextSection('IND00044')));
    end;

    var

        IansoftFactory: Codeunit IanSoftFactory;

    procedure IanInitializeInduction(InductionCalenderLines: Record "Induction Calender Lines")
    var
        InductionScheduleLines: Record "Induction Schedule Lines";
        EmployeeInductionLines: array[2] of Record "Employee Induction Lines";
        EmployeeInductionHeader: Record "Employee Induction Header";
        HrInductionItems: Record "Hr Induction Items";
        ProgressWindow: Dialog;
        HumanResourcesSetup: Record "Human Resources Setup";
        EmpInductionNo: Code[20];
        "No. Series": Codeunit "No. Series";
        Employee: Record Employee;
        InductionClearanceSection: Record "Induction Clearance Section";
        InductionDepartments: Record "Induction Departments";
        EmployeeInductionOverall: Record "Employee Induction Overall";
        SenderName: Text;
        SenderAddress: Text;
        Recipient: list of [Text];
        Subject: Text;
        Body: Text;
        SectionToUse: Code[20];
    begin
        Employee.Reset();
        Employee.SetRange(Status, Employee.Status::Active);
        Employee.SetFilter("Type of Employee", '=%1', Employee."Type of Employee"::Contract);
        Employee.SetFilter("Employment Date", '%1..%2', InductionCalenderLines."Start Date", InductionCalenderLines."End Date");
        if Employee.FindSet then begin
            ProgressWindow.Open('Creating Induction for #1######### \Creating item #2############### \Sending e-mail to #3##############');
            repeat
                ProgressWindow.Update(1, Employee."Full Name");

                HumanResourcesSetup.Get;
                HumanResourcesSetup.TestField("Employee Induction Nos.");
                EmployeeInductionHeader.Init;
                EmpInductionNo := "No. Series".GetNextNo(HumanResourcesSetup."Employee Induction Nos.", 0D, true);

                InductionDepartments.Reset();
                //InductionDepartments.SETRANGE(Location,Employee."Global Dimension 5 Code");
                if InductionDepartments.FindFirst() then begin
                    repeat
                        InductionClearanceSection."Employee No" := Employee."No.";
                        InductionClearanceSection."HOD No" := InductionDepartments.HOD;
                        InductionClearanceSection."HOD Name" := InductionDepartments."HOD Name";
                        InductionClearanceSection.Status := InductionClearanceSection.Status::Pending;
                        InductionClearanceSection.Department := InductionDepartments.Department;
                        InductionClearanceSection."Induction No" := EmpInductionNo;
                        InductionClearanceSection.Sequence := InductionDepartments.Sequence;
                        InductionClearanceSection.Insert;
                    until InductionDepartments.Next = 0;
                end;

                InductionDepartments.Reset();
                //InductionDepartments.SETRANGE(Location,Employee."Global Dimension 5 Code");
                InductionDepartments.SetCurrentKey(Sequence);
                InductionDepartments.SetAscending(Sequence, true);
                InductionDepartments.findfirst();

                EmployeeInductionHeader.No := EmpInductionNo;
                EmployeeInductionHeader."Employee No" := Employee."No.";
                EmployeeInductionHeader."Employee Name" := Employee."Full Name";
                EmployeeInductionHeader."Global Dimension 1 Code" := Employee."Global Dimension 1 Code";
                EmployeeInductionHeader."Global Dimension 2 Code" := Employee."Global Dimension 2 Code";
                EmployeeInductionHeader."Global Dimension 3 Code" := Employee."Global Dimension 3 Code";
                EmployeeInductionHeader."Induction Period" := InductionCalenderLines."Calender Code";
                EmployeeInductionHeader."Action ID" := InductionDepartments.HOD;
                EmployeeInductionHeader."Action Name" := InductionDepartments."HOD Name";
                EmployeeInductionHeader."Approver Name" := InductionDepartments."HOD Name";
                EmployeeInductionHeader."Action Section" := InductionDepartments.Department;
                EmployeeInductionHeader.Nature := EmployeeInductionHeader.Nature::Group;
                EmployeeInductionHeader.Status := EmployeeInductionHeader.Status::Inductee;
                EmployeeInductionHeader."Created By" := UserId;
                EmployeeInductionHeader."Created On" := CreateDateTime(Today, Time);
                if EmployeeInductionHeader.Insert then begin
                    InductionDepartments.Reset();
                    if InductionDepartments.FindSet then begin
                        repeat
                            EmployeeInductionOverall.Init;
                            EmployeeInductionOverall.Reset();
                            if EmployeeInductionOverall.FindLast then
                                EmployeeInductionOverall."Line No" := EmployeeInductionOverall."Line No" + 1
                            else
                                EmployeeInductionOverall."Line No" := 1;
                            EmployeeInductionOverall."Induction No" := EmpInductionNo;
                            EmployeeInductionOverall.Section := InductionDepartments.Department;
                            EmployeeInductionOverall."Is Mandatory" := InductionDepartments."Is Mandatory";
                            EmployeeInductionOverall.Insert;

                            HrInductionItems.Reset();
                            HrInductionItems.SetRange(Department, InductionDepartments.Department);
                            if HrInductionItems.FindSet then begin
                                repeat
                                    ProgressWindow.Update(2, HrInductionItems."Induction Item");
                                    EmployeeInductionLines[1].Init;
                                    EmployeeInductionLines[2].Reset();
                                    if EmployeeInductionLines[2].FindLast then
                                        EmployeeInductionLines[1]."Line No" := EmployeeInductionLines[2]."Line No" + 1
                                    else
                                        EmployeeInductionLines[1]."Line No" := 1;
                                    EmployeeInductionLines[1]."Induction No" := EmpInductionNo;
                                    EmployeeInductionLines[1]."Overall Line No" := EmployeeInductionOverall."Line No";
                                    EmployeeInductionLines[1]."Induction Item" := HrInductionItems."Induction Item";
                                    EmployeeInductionLines[1]."Expected Start Date" := InductionCalenderLines."Start Date";
                                    EmployeeInductionLines[1]."Expected End Date" := InductionCalenderLines."End Date";
                                    EmployeeInductionLines[1].Section := HrInductionItems.Department;
                                    EmployeeInductionLines[1].Insert;
                                until HrInductionItems.Next = 0;
                            end;
                        until InductionDepartments.Next = 0;
                    end;
                end;
                ProgressWindow.Update(3, Employee."Company E-Mail");
                Recipient.Add(Employee."Company E-Mail");
                Subject := 'Induction';
                Body := 'Dear ' + Employee."Full Name" +
                      '<br><br> This is to inform you that induction for the period ' + Format(InductionCalenderLines."Start Date") + '-' + Format(InductionCalenderLines."End Date") +
                      ' has been initialized<br><br>Kindly log in to the ESS and confirm ' +
                      '<br><br>Regards<br>Human Resources';
                IansoftFactory.IanSendEmailWithoutAttachement(Recipient, Subject, Body);
            until Employee.Next = 0;
            ProgressWindow.Close();
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendInductionToNextSection(InductionNo: Code[20]; ApprovalURL: Text)
    var
        EmployeeInductionHeader: Record "Employee Induction Header";
        InductionClearanceSection: Record "Induction Clearance Section";
        NextSection: Code[50];
        NextHOD: Code[50];
        NextHODName: Text;
        SenderName: Text;
        SenderAddress: Text;
        Recipient: List of [Text];
        Body: Text;
        Subject: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        Employee: Record Employee;
        EmployeeInductionOverall: Record "Employee Induction Overall";
        SenderNameRec: Text;
    begin
        EmployeeInductionHeader.Get(InductionNo);

        EmployeeInductionOverall.Reset();
        EmployeeInductionOverall.SetRange(Section, EmployeeInductionHeader."Action Section");
        EmployeeInductionOverall.SetRange("Induction No", InductionNo);
        if EmployeeInductionOverall.FindFirst() then begin
            if EmployeeInductionOverall."Is Mandatory" then
                Error('This section must be attended before proceeding to next one');
        end;

        InductionClearanceSection.Reset();
        InductionClearanceSection.SetRange("Employee No", EmployeeInductionHeader."Employee No");
        InductionClearanceSection.SetRange("Induction No", EmployeeInductionHeader.No);
        InductionClearanceSection.SetRange(Department, EmployeeInductionHeader."Action Section");
        InductionClearanceSection.findfirst();
        InductionClearanceSection.Status := InductionClearanceSection.Status::Cleared;
        InductionClearanceSection.Modify;

        EmployeeInductionOverall.Reset();
        EmployeeInductionOverall.SetRange(Section, EmployeeInductionHeader."Action Section");
        EmployeeInductionOverall.SetRange("Induction No", InductionNo);
        if EmployeeInductionOverall.FindFirst() then begin
            if EmployeeInductionOverall.Attended in [EmployeeInductionOverall.Attended::No] then
                EmployeeInductionOverall.TestField("Reason for Failure");
            EmployeeInductionOverall.TestField("Inductor Comments");
        end;

        InductionClearanceSection.Reset();
        InductionClearanceSection.SetCurrentKey(Sequence);
        InductionClearanceSection.SetAscending(Sequence, true);
        InductionClearanceSection.SetRange("Employee No", EmployeeInductionHeader."Employee No");
        InductionClearanceSection.SetRange("Induction No", EmployeeInductionHeader.No);
        InductionClearanceSection.SetRange(Status, InductionClearanceSection.Status::Pending);
        InductionClearanceSection.findfirst();

        Employee.Reset();
        Employee.Get(EmployeeInductionHeader."Action ID");
        SenderNameRec := Employee."Full Name";

        EmployeeInductionHeader."Action Section" := InductionClearanceSection.Department;
        EmployeeInductionHeader.Status := EmployeeInductionHeader.Status::Inductee;
        EmployeeInductionHeader."Approval Status" := EmployeeInductionHeader."Approval Status"::" ";
        EmployeeInductionHeader."Action ID" := InductionClearanceSection."HOD No";
        EmployeeInductionHeader."Action Name" := InductionClearanceSection."HOD Name";
        EmployeeInductionHeader.Modify;

        Employee.Get(EmployeeInductionHeader."Action ID");
        Recipient.add(Employee."Company E-Mail");
        Subject := 'Induction';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(SenderNameRec) +
              ' has sent their induction form to <b>' + Format(LowerCase(EmployeeInductionHeader."Action Section")) + '</b> for induction. <br>Kindly follow the Link below to induct: <br>' +
              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        Employee.Reset();
        Employee.Get(EmployeeInductionHeader."Employee No");
        Recipient.add(Employee."Company E-Mail");
        IanSoftFactory.IanSendEmailWithoutAttachement(Recipient, Subject, Body);
    end;

    procedure IanInitializeInductionIndividual(InductionNo: Code[20]; EmployeeNo: Code[20])
    var
        InductionScheduleLines: Record "Induction Schedule Lines";
        EmployeeInductionLines: array[2] of Record "Employee Induction Lines";
        EmployeeInductionHeader: Record "Employee Induction Header";
        HrInductionItems: Record "Hr Induction Items";
        ProgressWindow: Dialog;
        HumanResourcesSetup: Record "Human Resources Setup";
        EmpInductionNo: Code[20];
        "No. Series": Codeunit "No. Series";
        Employee: Record Employee;
        InductionClearanceSection: Record "Induction Clearance Section";
        InductionDepartments: Record "Induction Departments";
        EmployeeInductionOverall: Record "Employee Induction Overall";
        SenderName: Text;
        SenderAddress: Text;
        Recipient: List of [Text];
        Subject: Text;
        Body: Text;
        EmployeeCopy: Record Employee;
        FirstEmployee: Code[20];
    begin
        Employee.Reset();
        Employee.SetRange(Status, Employee.Status::Active);
        Employee.SetRange("No.", EmployeeNo);
        if Employee.FindSet then begin
            EmployeeInductionHeader.Init;
            InductionDepartments.Reset();
            //InductionDepartments.SETRANGE(Location,Employee."Global Dimension 5 Code");
            if InductionDepartments.FindFirst() then begin
                repeat
                    InductionClearanceSection."Employee No" := Employee."No.";
                    InductionClearanceSection."HOD No" := InductionDepartments.HOD;
                    InductionClearanceSection."HOD Name" := InductionDepartments."HOD Name";
                    InductionClearanceSection.Status := InductionClearanceSection.Status::Pending;
                    InductionClearanceSection.Department := InductionDepartments.Department;
                    InductionClearanceSection."Induction No" := InductionNo;
                    InductionClearanceSection.Sequence := InductionDepartments.Sequence;
                    InductionClearanceSection.Insert;
                until InductionDepartments.Next = 0;
            end;

            InductionDepartments.Reset();
            //InductionDepartments.SETRANGE(Location,Employee."Global Dimension 5 Code");
            InductionDepartments.SetCurrentKey(Sequence);
            InductionDepartments.SetAscending(Sequence, true);
            InductionDepartments.findfirst();

            FirstEmployee := InductionDepartments.HOD;


            InductionDepartments.Reset();
            InductionDepartments.SetFilter(Department, '<>%1', '');
            if InductionDepartments.FindSet then begin
                repeat
                    EmployeeInductionOverall.Init;
                    EmployeeInductionOverall.Reset();
                    if EmployeeInductionOverall.FindLast then
                        EmployeeInductionOverall."Line No" := EmployeeInductionOverall."Line No" + 1
                    else
                        EmployeeInductionOverall."Line No" := 1;
                    EmployeeInductionOverall."Induction No" := InductionNo;
                    EmployeeInductionOverall.Section := InductionDepartments.Department;
                    EmployeeInductionOverall.Insert;

                    HrInductionItems.Reset();
                    HrInductionItems.SetRange(Department, InductionDepartments.Department);
                    if HrInductionItems.FindSet then begin
                        repeat
                            EmployeeInductionLines[1].Init;
                            EmployeeInductionLines[2].Reset();
                            if EmployeeInductionLines[2].FindLast then
                                EmployeeInductionLines[1]."Line No" := EmployeeInductionLines[2]."Line No" + 1
                            else
                                EmployeeInductionLines[1]."Line No" := 1;
                            EmployeeInductionLines[1]."Induction No" := InductionNo;
                            EmployeeInductionLines[1]."Overall Line No" := EmployeeInductionOverall."Line No";
                            EmployeeInductionLines[1]."Induction Item" := HrInductionItems."Induction Item";
                            EmployeeInductionLines[1]."Expected Start Date" := 0D;
                            EmployeeInductionLines[1]."Expected End Date" := 0D;
                            EmployeeInductionLines[1].Section := HrInductionItems.Department;
                            EmployeeInductionLines[1].Insert;
                        until HrInductionItems.Next = 0;
                    end;
                until InductionDepartments.Next = 0;
            end;
            EmployeeInductionHeader.Get(InductionNo);
            EmployeeCopy.Reset();
            EmployeeCopy.Get(FirstEmployee);
            Recipient.Add(EmployeeCopy."Company E-Mail");
            Subject := 'Induction';
            Body := 'Dear ' + Employee."Full Name" +
                  '<br><br> This is to inform you that an induction process for ' + EmployeeInductionHeader."Employee Name" + ' has been initiated' +
                  '<br><br>Kindly log in to the ESS and confirm ' +
                  '<br><br>Regards<br>Human Resources';
            Recipient.Add(Employee."Company E-Mail");
            IansoftFactory.IanSendEmailWithoutAttachement(Recipient, Subject, Body);
        end;
    end;

    local procedure IanInsertRejectionComments(EmployeeInductionHeader: Record "Employee Induction Header"; RejectionComment: Text)
    var
        InductionRejectionComments: array[2] of Record "Induction Rejection Comments";
    begin
        InductionRejectionComments[1].Init;
        InductionRejectionComments[2].Reset();
        if InductionRejectionComments[2].FindLast then
            InductionRejectionComments[1]."Entry No" := InductionRejectionComments[2].Count + 1
        else
            InductionRejectionComments[1]."Entry No" := 1;
        InductionRejectionComments[1]."Induction No" := EmployeeInductionHeader.No;
        InductionRejectionComments[1]."Rejection Comments" := RejectionComment;
        InductionRejectionComments[1]."HOD No" := EmployeeInductionHeader."Action ID";
        InductionRejectionComments[1]."HOD Name" := EmployeeInductionHeader."Action Name";
        InductionRejectionComments[1].Section := EmployeeInductionHeader."Action Section";
        InductionRejectionComments[1].Insert;
    end;

    //[Scope('Personalization')]
    procedure IanRejectInduction(InductionNo: Code[20]; RejectionComment: Text; UrLToSend: Text)
    var
        EmployeeInductionHeader: Record "Employee Induction Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        EmployeeInductionHeader.Reset();
        EmployeeInductionHeader.Get(InductionNo);

        EmployeeInductionHeader."Approval Status" := EmployeeInductionHeader."Approval Status"::Rejected;
        EmployeeInductionHeader.Modify;

        IanInsertRejectionComments(EmployeeInductionHeader, RejectionComment);

        Employee.Get(EmployeeInductionHeader."Employee No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Induction Clearance';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(EmployeeInductionHeader."Action Name") +
              ' has rejected your induction.<br>Their rejction comments are as follows<br>'
              + Format(RejectionComment) + ' <br>Kindly follow the Link below to rectify: <br>' +
              Format(UrLToSend) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanApproveInduction(InductionNo: Code[20]; UrLToSend: Text)
    var
        EmployeeInductionHeader: Record "Employee Induction Header";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        EmployeeInductionHeader.Reset();
        EmployeeInductionHeader.Get(InductionNo);

        EmployeeInductionHeader."Approval Status" := EmployeeInductionHeader."Approval Status"::Approved;
        EmployeeInductionHeader.Status := EmployeeInductionHeader.Status::Inductee;
        EmployeeInductionHeader.Modify;

        Employee.Get(EmployeeInductionHeader."Employee No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Induction Clearance';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(EmployeeInductionHeader."Action Name") +
              ' has approved your induction. <br>Kindly follow the Link below to undertake the quiz: <br>' +
              Format(UrLToSend) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanSendInductionForApproval(InductionNo: Code[20]; UrLToSend: Text)
    var
        EmployeeInductionHeader: Record "Employee Induction Header";

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        EmployeeInductionHeader.Reset();
        EmployeeInductionHeader.Get(InductionNo);

        EmployeeInductionHeader.Status := EmployeeInductionHeader.Status::Inductor;
        EmployeeInductionHeader.Modify;

        Employee.Get(EmployeeInductionHeader."Action ID");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Induction Clearance';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(EmployeeInductionHeader."Employee Name") +
              ' has sent their induction for approval. <br>Kindly follow the Link below to send to indicate your comments and approve: <br>' +
              Format(UrLToSend) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanFindNextSection(InductionNo: Code[20]): Text
    var
        InductionClearanceSection: Record "Induction Clearance Section";
        EmployeeInductionHeader: Record "Employee Induction Header";
    begin
        EmployeeInductionHeader.Get(InductionNo);

        InductionClearanceSection.Reset();
        InductionClearanceSection.SetRange("Induction No", InductionNo);
        InductionClearanceSection.SetFilter(Department, '<>%1', EmployeeInductionHeader."Action Section");
        InductionClearanceSection.SetCurrentKey(Sequence);
        InductionClearanceSection.SetAscending(Sequence, true);
        InductionClearanceSection.SetRange(Status, InductionClearanceSection.Status::Pending);
        if InductionClearanceSection.FindFirst() then
            exit(LowerCase(Format(InductionClearanceSection.Department)))
        else
            exit('');
    end;

    //[Scope('Personalization')]
    procedure IanGenerateInductionQuestions(InductionNo: Code[20]; EmployeeNo: Code[20])
    var
        EmployeeInductionQuestions: array[2] of Record "Employee Induction Questions";
        InductionQuestions: Record "Induction Questions";
        EmployeeInductionHeader: Record "Employee Induction Header";
        EmployeeInductionLines: Record "Employee Induction Lines";
        EmployeeInductionOverall: Record "Employee Induction Overall";
    begin

        EmployeeInductionOverall.Reset();
        EmployeeInductionOverall.SetRange("Induction No", InductionNo);
        EmployeeInductionOverall.SetRange(Attended, EmployeeInductionOverall.Attended::" ");
        if EmployeeInductionOverall.FindFirst() then
            Error('There is a section that has not been done [%1]', EmployeeInductionOverall.Section);

        EmployeeInductionHeader.Reset();
        EmployeeInductionHeader.Get(InductionNo);
        //EmployeeInductionHeader.TESTFIELD("Employee Overall Comment");
        EmployeeInductionHeader."Overall Status" := EmployeeInductionHeader."Overall Status"::Questions;
        EmployeeInductionHeader.Modify;

        InductionQuestions.Reset();
        if InductionQuestions.FindSet then begin
            repeat
                EmployeeInductionQuestions[1].Init;
                EmployeeInductionQuestions[1]."Employee No" := EmployeeNo;
                EmployeeInductionQuestions[1]."Induction No" := InductionNo;
                EmployeeInductionQuestions[1].Question := InductionQuestions.Question;
                EmployeeInductionQuestions[1]."Question Line No" := InductionQuestions."Line No";
                EmployeeInductionQuestions[1]."Preferred Answer" := InductionQuestions.Answer;
                EmployeeInductionQuestions[2].Reset();
                if EmployeeInductionQuestions[2].FindLast then
                    EmployeeInductionQuestions[1]."Line No" := EmployeeInductionQuestions[2].Count + 1
                else
                    EmployeeInductionQuestions[1]."Line No" := 1;
                EmployeeInductionQuestions[1].Insert;
            until InductionQuestions.Next = 0;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSubmitAnswersToHr(InductionNo: Code[20]; UrLToSend: Text)
    var
        EmployeeInductionHeader: Record "Employee Induction Header";

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
        EmployeeInductionQuestions: Record "Employee Induction Questions";
        UserSetup: Record "User Setup";

    begin
        EmployeeInductionHeader.Reset();
        EmployeeInductionHeader.Get(InductionNo);

        EmployeeInductionHeader."Overall Status" := EmployeeInductionHeader."Overall Status"::HR;
        EmployeeInductionHeader.Status := EmployeeInductionHeader.Status::Closed;
        EmployeeInductionHeader."Date of Exam Completion" := Today;
        EmployeeInductionHeader.Modify;


        EmployeeInductionQuestions.Reset();
        EmployeeInductionQuestions.SetRange("Employee No", EmployeeInductionHeader."Employee No");
        EmployeeInductionQuestions.SetRange("Induction No", InductionNo);
        if EmployeeInductionQuestions.FindSet then begin
            repeat
                if EmployeeInductionQuestions.Pass = false then
                    Error('You have not answered correctly question [%1]', EmployeeInductionQuestions.Question);
            until EmployeeInductionQuestions.Next = 0;
        end;


        Employee.Get(EmployeeInductionHeader."Employee No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Induction Clearance';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' +
              ' You have successfully submited your questions to HR for closure.' +
              ' <br>Thank you for participating in the process<br>' +
              ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        UserSetup.Reset();
        UserSetup.SetRange("Is HR Admin", true);
        if UserSetup.FindSet then
            repeat
                Recepient.Add(UserSetup."E-Mail");
            until UserSetup.Next = 0;
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanRejectInductionAnswers(InductionNo: Code[20]; UrLToSend: Text)
    var
        EmployeeInductionHeader: Record "Employee Induction Header";

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        EmployeeInductionHeader.Reset();
        EmployeeInductionHeader.Get(InductionNo);

        EmployeeInductionHeader."Overall Status" := EmployeeInductionHeader."Overall Status"::Questions;
        EmployeeInductionHeader.Status := EmployeeInductionHeader.Status::Closed;
        EmployeeInductionHeader.Modify;



        Employee.Get(EmployeeInductionHeader."Employee No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Induction Clearance';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(EmployeeInductionHeader."Action Name") +
              ' has approved your induction. <br>Kindly follow the Link below to send to the next section: <br>' +
              Format(UrLToSend) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanCloseInduction(InductionNo: Code[20])
    var
        EmployeeInductionHeader: Record "Employee Induction Header";

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        EmployeeInductionHeader.Reset();
        EmployeeInductionHeader.Get(InductionNo);

        EmployeeInductionHeader."Overall Status" := EmployeeInductionHeader."Overall Status"::Closed;
        EmployeeInductionHeader.Status := EmployeeInductionHeader.Status::Closed;
        EmployeeInductionHeader."Date Closure" := Today;
        EmployeeInductionHeader.Modify;



        Employee.Get(EmployeeInductionHeader."Employee No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Induction Clearance';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(EmployeeInductionHeader."Action Name") +
              ' has approved your induction. <br>Kindly follow the Link below to send to the next section: <br>' +
              ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanSendInductionEmployee(InductionNo: Code[20]; UrLToSend: Text)
    var
        EmployeeInductionHeader: Record "Employee Induction Header";

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        EmployeeInductionHeader.Reset();
        EmployeeInductionHeader.Get(InductionNo);

        EmployeeInductionHeader."Action Section" := '';
        EmployeeInductionHeader."Overall Status" := EmployeeInductionHeader."Overall Status"::Employee;
        EmployeeInductionHeader.Status := EmployeeInductionHeader.Status::Inductee;
        EmployeeInductionHeader.Modify;



        Employee.Get(EmployeeInductionHeader."Employee No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Induction Clearance';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(EmployeeInductionHeader."Action Name") +
              ' has approved your induction. <br>Kindly follow the Link below to send to the next section: <br>' +
              Format(UrLToSend) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanIsThereNextSection(InductionNo: Code[20]): Boolean
    var
        InductionClearanceSection: Record "Induction Clearance Section";
        EmployeeInductionHeader: Record "Employee Induction Header";
    begin
        EmployeeInductionHeader.Get(InductionNo);

        InductionClearanceSection.Reset();
        InductionClearanceSection.SetRange("Induction No", InductionNo);
        InductionClearanceSection.SetCurrentKey(Sequence);
        InductionClearanceSection.SetAscending(Sequence, true);
        InductionClearanceSection.SetRange(Status, InductionClearanceSection.Status::Pending);
        if InductionClearanceSection.Count = 1 then
            exit(false)
        else
            exit(true);
    end;

    //[Scope('Personalization')]
    procedure IanSendInductionToCeo(InductionNo: Code[20]; UrLToSend: Text)
    var
        EmployeeInductionHeader: Record "Employee Induction Header";

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        EmployeeInductionHeader.Reset();
        EmployeeInductionHeader.Get(InductionNo);

        EmployeeInductionHeader."Overall Status" := EmployeeInductionHeader."Overall Status"::CEO;
        EmployeeInductionHeader.Status := EmployeeInductionHeader.Status::Inductee;
        EmployeeInductionHeader.Modify;



        Employee.Get(EmployeeInductionHeader."CEO Emp No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Induction Clearance';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(EmployeeInductionHeader."Action Name") +
              ' has approved your induction. <br>Kindly follow the Link below to send to the next section: <br>' +
              Format(UrLToSend) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanSendInductionToHOF(InductionNo: Code[20]; UrLToSend: Text)
    var
        EmployeeInductionHeader: Record "Employee Induction Header";

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        EmployeeInductionHeader.Reset();
        EmployeeInductionHeader.Get(InductionNo);

        EmployeeInductionHeader."Overall Status" := EmployeeInductionHeader."Overall Status"::HOF;
        EmployeeInductionHeader.Status := EmployeeInductionHeader.Status::Inductee;
        EmployeeInductionHeader.Modify;



        Employee.Get(EmployeeInductionHeader."HFO Emp No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Induction Clearance';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(EmployeeInductionHeader."Action Name") +
              ' has approved your induction. <br>Kindly follow the Link below to send to the next section: <br>' +
              Format(UrLToSend) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanSendInductionToHOO(InductionNo: Code[20]; UrLToSend: Text)
    var
        EmployeeInductionHeader: Record "Employee Induction Header";

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        EmployeeInductionHeader.Reset();
        EmployeeInductionHeader.Get(InductionNo);

        EmployeeInductionHeader."Overall Status" := EmployeeInductionHeader."Overall Status"::HOO;
        EmployeeInductionHeader.Status := EmployeeInductionHeader.Status::Inductee;
        EmployeeInductionHeader.Modify;



        Employee.Get(EmployeeInductionHeader."HOO Emp No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Induction Clearance';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(EmployeeInductionHeader."Action Name") +
              ' has approved your induction. <br>Kindly follow the Link below to send to the next section: <br>' +
              Format(UrLToSend) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanSubmitBackToHr(InductionNo: Code[20]; UrLToSend: Text)
    var
        EmployeeInductionHeader: Record "Employee Induction Header";

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        EmployeeInductionHeader.Reset();
        EmployeeInductionHeader.Get(InductionNo);

        EmployeeInductionHeader."Overall Status" := EmployeeInductionHeader."Overall Status"::HR;
        EmployeeInductionHeader.Status := EmployeeInductionHeader.Status::Closed;
        EmployeeInductionHeader.Modify;



        Employee.Get(EmployeeInductionHeader."Employee No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Induction Clearance';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(EmployeeInductionHeader."Action Name") +
              ' has approved your induction. <br>Kindly follow the Link below to send to the next section: <br>' +
              Format(UrLToSend) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;
}

