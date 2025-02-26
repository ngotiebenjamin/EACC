codeunit 52203437 "Contract Expiry Notification"
{

    trigger OnRun()
    begin
        // NotifyStakeHoldersOnShortTermContractExpiry();
        // NotifyStakeHoldersOnLongTermContractExpiry();
        HumanResourcesSetup.Get;

        Employee.Reset();
        Employee.SetRange("End of Contract Date", CalcDate(HumanResourcesSetup."Contract Exp. Not. Period", Today));
        if Employee.FindSet() then begin
            repeat
                GeneratedEmployeeNoString := '';
                GeneratedEmployeeNameString := '';
                GeneratedEmployeeNoString := Employee."No.";
                GeneratedEmployeeNameString := Employee."Full Name";
                CountNoEmployees += 1;
                CombinedGeneratedString += Format(CountNoEmployees) + '. ' +
                                           '<b>Employee No. :</b>' + GeneratedEmployeeNoString + '. <b>Name: </b>' + GeneratedEmployeeNameString + '<br>';
            until Employee.Next = 0;
            ;
        end;
        UserSetup.Reset();
        UserSetup.SetRange("Is HR Admin", true);
        if UserSetup.FindSet then begin
            repeat
                Employee.Reset();
                Employee.SetRange("No.", UserSetup."Employee No.");
                if Employee.FindFirst() then begin
                    ReceiverName := Employee."Full Name";
                    Recipients.add(UserSetup."E-Mail");
                end;
                Subject := 'End of Employee contracts';
                Body := 'Hello ' + Employee."Full Name" + '<br> The Following employee(s) contract are due to expire in <b>' +
                      Format(HumanResourcesSetup."Contract Exp. Not. Period") + '(s)</b> Time<br>' +
                     CombinedGeneratedString + '<br> This is a system generated email please do not reply to it <br> Regards';
                if CombinedGeneratedString <> '' then
                    IanSoftFactory.IanSendEmailWithoutAttachement(Recipients, Subject, Body);
            until UserSetup.Next = 0;
        end;
    end;

    var
        SenderName: Text;
        SenderAddress: Text;
        Recipients: list of [Text];
        Subject: Text;
        Body: Text;
        ReceiverName: Text;
        Employee: Record Employee;
        HumanResourcesSetup: Record "Human Resources Setup";
        UserSetup: Record "User Setup";
        GeneratedEmployeeNoString: Text;
        GeneratedEmployeeNameString: Text;
        CountNoEmployees: Integer;
        CombinedGeneratedString: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        CCRecipients: List of [Text];
        BCCRecipients: List of [Text];
        ToRecipients: List of [Text];


    Procedure NotifyStakeHoldersOnLongTermContractExpiry()
    var
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAdress: Text;
        Recepient: list of [Text];
        Subject: Text;
        Body: Text;
        Emp: Record Employee;
        HRNotificationSetup: Record "Hr Notification Setup";
        UserSetup: Record "User Setup";
        GeneratedEmployeeNoString: Text;
        GeneratedEmployeeNameString: Text;
        CountNoEmployees: Integer;
        CombinedGeneratedString: Text;
        CCRecipients: List of [Text];
        BCCRecipients: List of [Text];
        ToRecipients: List of [Text];
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        EmployeeContract: Record "Employee Contract Details";
        NewEmployeeContractDonors: Record "New Employee Donors";
        Recepient1: Text;
        ListofPeriods: List of [Text];
        Periods: Text;
        PeriodToCheck: Date;
        item: Text;
        Items: Text;
        LDateformula: DateFormula;
        IsExpartriate: Boolean;
    begin
        Clear(ListofPeriods);
        HRNotificationSetup.Get();
        // ListofPeriods.Add(HumanResourcesSetup."Contract Exp HR Not Period");
        Periods := '';
        Periods := HRNotificationSetup."LT Contract Exp HR Not Period";
        ListofPeriods := Periods.Split(',');
        PeriodToCheck := 0D;
        IsExpartriate := false;
        Evaluate(LDateformula, '1Y');
        foreach item in ListofPeriods do begin
            PeriodToCheck := CalcDate(item, Today);

            EmployeeContract.Reset();
            EmployeeContract.SetRange("Contract Status", EmployeeContract."Contract Status"::Active);
            EmployeeContract.SetRange("Contract End Date", PeriodToCheck);
            EmployeeContract.SetFilter("Contract Period", '>=%1', LDateformula);
            if EmployeeContract.FindSet() then begin
                repeat
                    Emp.Get(EmployeeContract."Employee No");
                    case Emp."Type of Employee" of
                        Emp."Type of Employee"::"Expertriate-Non-Payable",
                        Emp."Type of Employee"::"Expertriate-Payable":
                            IsExpartriate := true;
                    end;
                    Clear(ToRecipients);
                    Clear(CCRecipients);
                    Clear(BCCRecipients);
                    GeneratedEmployeeNoString := '';
                    GeneratedEmployeeNameString := '';
                    GeneratedEmployeeNoString := Emp."No.";
                    GeneratedEmployeeNameString := Emp."Full Name";
                    CountNoEmployees += 1;
                    CombinedGeneratedString += Format(CountNoEmployees) + '. ' +
                                               '<b>Employee No. :</b>' + GeneratedEmployeeNoString + '. <b>Name: </b>' + GeneratedEmployeeNameString + '<br>';
                    if IsExpartriate then
                        ToRecipients.Add(Emp."E-Mail");
                    NewEmployeeContractDonors.Reset();
                    NewEmployeeContractDonors.SetRange("Employee No", Emp."No.");
                    // NewEmployeeContractDonors.SetRange("Contract Code", EmployeeContract."Contract Code");
                    NewEmployeeContractDonors.SetRange("Contract Line No", EmployeeContract."Line No");
                    if NewEmployeeContractDonors.FindSet() then
                        repeat
                            if IsExpartriate then
                                CCRecipients.add(GetGrantPIEmail(NewEmployeeContractDonors."Donor Code"))
                            else
                                ToRecipients.add(GetGrantPIEmail(NewEmployeeContractDonors."Donor Code"));
                        until NewEmployeeContractDonors.Next() = 0;

                    if ToRecipients.Get(1, Recepient1) then begin
                        UserSetup.Reset();
                        UserSetup.SetRange("Contract Management", true);
                         UserSetup.SetFilter("E-Mail", '<>%1', '');
                        if UserSetup.FindSet() then begin
                            repeat
                                if UserSetup."E-Mail" <> Recepient1 then begin
                                    if IsExpartriate then
                                        BCCRecipients.add(UserSetup."E-Mail")
                                    else
                                        CCRecipients.add(UserSetup."E-Mail");
                                end;

                            until UserSetup.Next() = 0;
                        end;
                        Subject := '';
                        Subject := StrSubstNo('%1 End of contract', Emp."Full Name");
                        Body := '';
                        if IsExpartriate then
                            Body := 'Dear '+Emp.FullName() + ', <br> This is to notify you that your contract  is set to expire on <b>' + format(PeriodToCheck) + '</b><br>' +
                              '<br> This is a system generated email please do not reply to it <br> Kind Regards <br> Human Resources Department'
                        else
                        Body := 'Hello ' + '<br> This is to notify you of Employee <b>' + Emp."No." + '' + Emp."Full Name" + '</b> contract which is set to expire on <b>' + format(PeriodToCheck) + '</b><br>' +
                              '<br> This is a system generated email please do not reply to it <br> Kind Regards <br> Human Resources Department';
                        EmailMessage.Create(ToRecipients, Subject, Body, true, CCRecipients, BCCRecipients);
                        Email.Send(EmailMessage)
                    end;
                until EmployeeContract.Next() = 0;
            end;
        end;
    end;

    Procedure NotifyStakeHoldersOnShortTermContractExpiry()
    var
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAdress: Text;
        Recepient: list of [Text];
        Subject: Text;
        Body: Text;
        Emp: Record Employee;
        HRNotificationSetup: Record "Hr Notification Setup";
        UserSetup: Record "User Setup";
        GeneratedEmployeeNoString: Text;
        GeneratedEmployeeNameString: Text;
        CountNoEmployees: Integer;
        CombinedGeneratedString: Text;
        CCRecipients: List of [Text];
        BCCRecipients: List of [Text];
        ToRecipients: List of [Text];
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        EmployeeContract: Record "Employee Contract Details";
        NewEmployeeContractDonors: Record "New Employee Donors";
        Recepient1: Text;
        ListofPeriods: List of [Text];
        Periods: Text;
        PeriodToCheck: Date;
        item: Text;
        Items: Text;
        LDateformula: DateFormula;
    begin
        Clear(ListofPeriods);
        HRNotificationSetup.Get();
        // ListofPeriods.Add(HumanResourcesSetup."Contract Exp HR Not Period");
        Periods := '';
        Periods := HRNotificationSetup."ST Contract Exp HR Not Period";
        ListofPeriods := Periods.Split(',');
        PeriodToCheck := 0D;
        Evaluate(LDateformula, '1Y');
        foreach item in ListofPeriods do begin
            PeriodToCheck := CalcDate(item, Today);

            EmployeeContract.Reset();
            EmployeeContract.SetRange("Contract Status", EmployeeContract."Contract Status"::Active);
            EmployeeContract.SetRange("Contract End Date", PeriodToCheck);
            EmployeeContract.SetFilter("Contract Period", '<%1', LDateformula);
            if EmployeeContract.FindSet() then begin
                repeat
                    Emp.Get(EmployeeContract."Employee No");

                    Clear(ToRecipients);
                    Clear(CCRecipients);
                    Clear(BCCRecipients);
                    GeneratedEmployeeNoString := '';
                    GeneratedEmployeeNameString := '';
                    GeneratedEmployeeNoString := Emp."No.";
                    GeneratedEmployeeNameString := Emp."Full Name";
                    CountNoEmployees += 1;
                    CombinedGeneratedString += Format(CountNoEmployees) + '. ' +
                                               '<b>Employee No. :</b>' + GeneratedEmployeeNoString + '. <b>Name: </b>' + GeneratedEmployeeNameString + '<br>';


                    NewEmployeeContractDonors.Reset();
                        NewEmployeeContractDonors.SetRange("Employee No", Emp."No.");
                       // NewEmployeeContractDonors.SetRange("Contract Code", EmployeeContract."Contract Code");
                        NewEmployeeContractDonors.SetRange("Contract Line No", EmployeeContract."Line No");
                        if NewEmployeeContractDonors.FindSet() then
                            repeat
                                ToRecipients.add(GetGrantPIEmail(NewEmployeeContractDonors."Donor Code"));
                            until NewEmployeeContractDonors.Next() = 0;

                    if ToRecipients.Get(1, Recepient1) then begin
                        UserSetup.Reset();
                        UserSetup.SetRange("Contract Management", true);
                         UserSetup.SetFilter("E-Mail", '<>%1', '');
                        if UserSetup.FindSet() then begin
                            repeat
                                if UserSetup."E-Mail" <> Recepient1 then
                                    CCRecipients.add(UserSetup."E-Mail");
                            until UserSetup.Next() = 0;
                        end;
                        Subject := '';
                        Subject := StrSubstNo('%1 End of contract', Emp."Full Name");
                        Body := '';
                        Body := 'Hello ' + '<br> This is to notify you of Employee <b>' + Emp."No." +'' + Emp."Full Name" + '</b> contract which is set to expire on <b>' + format(PeriodToCheck) + '</b><br>' +
                              '<br> This is a system generated email please do not reply to it <br> Kind Regards <br> Human Resources Department';
                        EmailMessage.Create(ToRecipients, Subject, Body, true, CCRecipients, BCCRecipients);
                        Email.Send(EmailMessage)
                    end;
                until EmployeeContract.Next() = 0;
            end;
        end;
    end;

    local procedure GetGrantPIEmail(GrantNo: Code[50]): Text
    var
        DonorList: Record "Donor List";
        Emp: Record Employee;
        UserSetup: Record "User Setup";
        IansoftFactory: Codeunit IansoftFactory;
        PIUserId: Code[50];
    begin
        PIUserId := '';
        DonorList.Get(GrantNo);
        if Emp.Get(CopyStr(DonorList."Principal Investigator",1,20)) then begin
            PIUserId := IansoftFactory.GetUserId(DonorList."Principal Investigator");
        end else
            if UserSetup.get(DonorList."Principal Investigator") then
                PIUserId := DonorList."Principal Investigator";
        if UserSetup.Get(PIUserId) then
            exit(UserSetup."E-Mail");
    end;

    
}

