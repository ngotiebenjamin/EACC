codeunit 52203453 "Grievance & Disciplinary"
{

    trigger OnRun()
    begin
    end;

    //[Scope('Personalization')]
    procedure IanSendGrievanceForAcceptance(GrievanceNo: Code[20]; UrLToSend: Text)
    var
        Grievance: Record Grievances;

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        Grievance.Reset();
        Grievance.Get(GrievanceNo);

        Grievance.TestField("Grievance Type");
        Grievance.TestField("Grievance Description");
        Grievance.TestField("Grievance  Against");
        Grievance.Status := Grievance.Status::HRO;
        Grievance.Modify;

        if Employee.Get(Grievance."HRO Emp No") then begin
            Recepient.Add(Employee."Company E-Mail");
            Subject := 'Grievances';
            Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(Grievance."Employee Name") +
                  ' has sent a grievance for review. <br>Kindly follow the Link below to send to HRM accept or reject: <br>' +
                  Format(UrLToSend) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
            IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanAcceptGrievance(GrievanceNo: Code[20])
    var
        Grievance: Record Grievances;

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        Grievance.Reset();
        Grievance.Get(GrievanceNo);

        Grievance.Status := Grievance.Status::Accepted;
        Grievance.Modify;

        Employee.Get(Grievance."Employee No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Grievance Acceptance';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(Grievance."HRO Name") +
              ' has accepted your grievance. ' +
              ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanRejectGrievance(GrievanceNo: Code[20]; RejectionComment: Text; UrLToSend: Text)
    var
        Grievances: Record Grievances;

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        Grievances.Reset();
        Grievances.Get(GrievanceNo);

        Grievances.Status := Grievances.Status::Rejected;
        Grievances."Rejection Comments" := RejectionComment;
        Grievances.Modify;

        Employee.Get(Grievances."Employee No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Grievance Rejection';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(Grievances."HRO Name") +
              ' has rejected your grievance.<br>Their rejction comments are as follows<br>'
              + Format(RejectionComment) + '<br>Contact hr for any further clarification' +
              ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanCloseGrievance(GrievanceNo: Code[20])
    var
        Grievance: Record Grievances;

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        Grievance.Reset();
        Grievance.Get(GrievanceNo);
        if Grievance.Status = Grievance.Status::HRM then
        Grievance.TestField("HRM Rejection Comments")
        else
        Grievance.TestField("Rejection Comments");
        Grievance.Status := Grievance.Status::Closed;
        Grievance.Modify;

        Employee.Get(Grievance."Employee No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Grievance Closure';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(Grievance."HRO Name") +
              ' has closed your grievance. ' +
              ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanConvertGrievanceToDisciplinary(GrievanceNo: Code[20]) CaseNo: Code[20]
    var
        Grievance: Record Grievances;

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
        DisciplinaryCaseHeader: Record "Disciplinary Case Header";
        "No. Series": Codeunit "No. Series";
        HumanResourcesSetup: Record "Human Resources Setup";
    begin
        Grievance.Reset();
        Grievance.Get(GrievanceNo);


        Grievance.TestField("HOH Findings");
        Grievance.Status := Grievance.Status::"Converted to Disciplinary";
        Grievance.Modify;


        DisciplinaryCaseHeader.Init;
        HumanResourcesSetup.Get;
        CaseNo := "No. Series".GetNextNo(HumanResourcesSetup."Disciplinary Cases Nos", Today, true);
        DisciplinaryCaseHeader.No := CaseNo;
        DisciplinaryCaseHeader."Created On" := Today;
        DisciplinaryCaseHeader."Created By" := UserId;
        DisciplinaryCaseHeader."Employee No" := Grievance."Employee No";
        DisciplinaryCaseHeader."Employee Name" := Grievance."Employee Name";
        DisciplinaryCaseHeader.Type := DisciplinaryCaseHeader.Type::Disciplinary;
        DisciplinaryCaseHeader.Offender := Grievance."Grievance  Against";
        DisciplinaryCaseHeader."Offense Description" := Grievance."Grievance Description";
        DisciplinaryCaseHeader.Witness := Grievance.Witness;
        DisciplinaryCaseHeader."Witness Name" := Grievance."Witness Name";
        DisciplinaryCaseHeader."Name of Offender" := Grievance.Name;
        DisciplinaryCaseHeader."Type of Offense" := Grievance."Grievance Type";
        DisciplinaryCaseHeader."Offense Description" := Grievance."Grievance Description";
        DisciplinaryCaseHeader.Insert;

        Employee.Get(Grievance."Employee No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Grievance Closure';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(Grievance."HRO Name") +
              ' has converted your grievance to a disciplinary case ' +
              ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);


        exit(CaseNo);
    end;

    //[Scope('Personalization')]
    procedure IanCloseDisciplinary(DisciplinaryNo: Code[20])
    var
        Disciplinary: Record "Disciplinary Case Header";

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
        PayrollTransactionCode: Record "Payroll Transaction Code";
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        PayrollPeriods: Record "Payroll Periods";
    begin
        Disciplinary.Reset();
        Disciplinary.Get(DisciplinaryNo);

        Disciplinary.Status := Disciplinary.Status::Resolved;
        Disciplinary.Modify;


        if Disciplinary."Surcharge Employee" then begin
            //Disciplinary.TESTFIELD(Amount);
            PayrollTransactionCode.Reset();
            PayrollTransactionCode.SetRange("Special Transactions", PayrollTransactionCode."Special Transactions"::"Value of Quarters");
            PayrollTransactionCode.findfirst();

            PayrollPeriods.Reset();
            PayrollPeriods.SetRange(Closed, false);
            PayrollPeriods.findfirst();


            PayrollEmployeeTransaction.Init;
            PayrollEmployeeTransaction.Validate("Employee Code", Disciplinary."Employee No");
            PayrollEmployeeTransaction.Validate("Transaction Code", PayrollTransactionCode."Transaction Code");
            PayrollEmployeeTransaction.Validate(Amount, Disciplinary.Amount);
            if not PayrollEmployeeTransaction.Get(Disciplinary."Employee No", PayrollTransactionCode."Transaction Code",
                                                  PayrollPeriods."Start Date", PayrollPeriods."Period Month", PayrollPeriods."Period Year") then
                PayrollEmployeeTransaction.Insert
            else begin
                PayrollEmployeeTransaction.Get(Disciplinary."Employee No", PayrollTransactionCode."Transaction Code",
                                                    PayrollPeriods."Start Date", PayrollPeriods."Period Month", PayrollPeriods."Period Year");
                PayrollEmployeeTransaction.Amount += Disciplinary.Amount;
                PayrollEmployeeTransaction.Modify;
            end;
        end;

        Employee.Get(Disciplinary."Employee No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Grievance Closure';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(Disciplinary."HRO Name") +
              ' has closed your grievance. ' +
              ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanWithdrawGrievance(GrievanceNo: Code[20]; WithdrawalReason: Text; UrLToSend: Text)
    var
        Grievances: Record Grievances;

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        Grievances.Reset();
        Grievances.Get(GrievanceNo);

        //Grievances.TESTFIELD(hro);
        Grievances.Status := Grievances.Status::"Awaiting Consent";
        Grievances."Rejection Comments" := WithdrawalReason;
        Grievances.Modify;

        Employee.Get(Grievances."Employee No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Grievance Rejection';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(Grievances."HRO Name") +
              ' has rejected your grievance.<br>Their rejction comments are as follows<br>'
              + Format(WithdrawalReason) + '<br>Contact hr for any further clarification' +
              ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanAcceptGrievanceWithdrawal(GrievanceNo: Code[20]; RejectionComment: Text; UrLToSend: Text)
    var
        Grievances: Record Grievances;

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        Grievances.Reset();
        Grievances.Get(GrievanceNo);

        Grievances.Status := Grievances.Status::Closed;
        Grievances.Modify;

        Employee.Get(Grievances."Employee No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Grievance Rejection';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(Grievances."HRO Name") +
              ' has rejected your grievance.<br>Their rejction comments are as follows<br>'
              + Format(RejectionComment) + '<br>Contact hr for any further clarification' +
              ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanSendGrievanceToHRM(GrievanceNo: Code[20]; UrlTosend: Text)
    var
        Grievance: Record Grievances;

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        Grievance.Reset();
        Grievance.Get(GrievanceNo);

        Grievance.TestField("HRO Findings");
        Grievance.TestField("Complaint Classification");
        Grievance.TestField("Severity of grievance");
        Grievance.Status := Grievance.Status::HRM;
        Grievance.Modify;

        Employee.Get(Grievance."HRM Emp No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Grievance Reporting';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(Grievance."HRO Name") +
              ' has send a grievance belonging to ' + Format(Employee."Full Name") + ' for your comment a closure ' +
              ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanSendGrievanceBackToHRM(GrievanceNo: Code[20]; RejectionComment: Text)
    var
        Grievance: Record Grievances;

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        Grievance.Reset();
        Grievance.Get(GrievanceNo);

        Grievance.Status := Grievance.Status::HRO;
        Grievance."Rejection Comments" := RejectionComment;
        Grievance.Modify;


        Employee.Get(Grievance."HRO Emp No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Grievance Rejection';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(Grievance."HRM Emp Name") +
              ' has send a grievance belonging to ' + Format(Employee."Full Name") + ' back to you for action.<br>' +
              'Rejection comments are as follows <br><br>' +
              Format(RejectionComment) +
              ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;

    //[Scope('Personalization')]
    procedure IanSendGrievanceToHOH(GrievanceNo: Code[20]; UrlToSend: Text)
    var
        Grievance: Record Grievances;

        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        Grievance.Reset();
        Grievance.Get(GrievanceNo);

        Grievance.TestField("HRM Findings");
        Grievance.TestField("HRM Comment");
        Grievance.Status := Grievance.Status::HOH;
        Grievance.Modify;

        Employee.Get(Grievance."HOH Emp No");
        Recepient.Add(Employee."Company E-Mail");
        Subject := 'Grievance Reporting';
        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(Grievance."HRM Emp Name") +
              ' has send a grievance belonging to ' + Format(Employee."Full Name") + ' for your review' +
              ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
    end;
}

