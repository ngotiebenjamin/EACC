codeunit 52203480 "Probation Ending Period HOD"
{

    trigger OnRun()
    begin
        NotifyHOD();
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
        HODtoCC: Text;

    procedure NotifyHOD()
    var
        DimensionValue: Record "Dimension Value";
        CCRecepient: List of [Text];
        BCCRecepient: List of [Text];
        ToRecepient: List of [Text];
        EmpHOD: Record Employee;
        EmailMessage: Codeunit "Email Message";
        Mail: Codeunit Email;
    begin
        DimensionValue.Reset();
        DimensionValue.SetRange("Dimension Code", 'DEPARTMENT');
        DimensionValue.SetFilter(Code, '<>%1', '');
        if DimensionValue.FindSet() then begin
            repeat
                CombinedGeneratedString := '';
                HODtoCC := '';
                Clear(CCRecepient);
                Clear(BCCRecepient);
                Clear(ToRecepient);
                Body := '';
                Subject := '';
                HumanResourcesSetup.Get;
                Employee.Reset();
                Employee.SetRange("End of Probation Period", CalcDate(HumanResourcesSetup."Probation Notifications", Today));
                Employee.SetRange("Global Dimension 2 Code", DimensionValue.Code);
                if Employee.FindSet then begin
                    repeat
                        GeneratedEmployeeNoString := '';
                        GeneratedEmployeeNameString := '';
                        GeneratedEmployeeNoString := Employee."No.";
                        GeneratedEmployeeNameString := Employee."Full Name";
                        CountNoEmployees += 1;
                        CombinedGeneratedString += Format(CountNoEmployees) + '. ' +
                                                   '<b>Employee No. :</b>' + GeneratedEmployeeNoString + '. <b>Name: </b>' + GeneratedEmployeeNameString + '<br>';

                    until Employee.Next = 0;
                end;
                UserSetup.Reset();
                UserSetup.SetRange("Head of Department", Employee."Global Dimension 2 Code");
                if UserSetup.FindFirst() then begin
                    HODtoCC := UserSetup."E-Mail";
                    HODtoCC := UserSetup."E-Mail";
                    if EmpHOD.Get(UserSetup."Employee No.") then begin
                        Subject := 'Probation Period Expiry';
                        Body := 'Dear' + EmpHOD."Full Name" + '<br> The Following employee(s) probation periods are due to expire in <b>' +
                       Format(HumanResourcesSetup."Probation Notifications") + '(s)</b> Time<br>' +
                      CombinedGeneratedString + '<br> This is a system generated email please do not reply to it <br> Regards';
                        if CombinedGeneratedString <> '' then begin
                            UserSetup.Reset();
                            UserSetup.SetRange("Is HR Admin", true);
                            if UserSetup.FindSet then begin
                                repeat
                                    Employee.Reset();
                                    Employee.SetRange("No.", UserSetup."Employee No.");
                                    if Employee.FindFirst() then begin
                                        CCRecepient.Add(UserSetup."E-Mail");
                                    end;
                                until UserSetup.Next = 0;
                            end;
                            EmailMessage.Create(ToRecepient, Subject, Body, true, CCRecepient, BCCRecepient);
                            Mail.Send(EmailMessage);
                        end;
                    end;
                end;
            until DimensionValue.Next() = 0;
        end;
    end;

    Procedure Archive()
    begin
        HumanResourcesSetup.Get;

        Employee.Reset();
        Employee.SetRange("End of Probation Period", CalcDate(HumanResourcesSetup."Probation Notifications", Today));
        if Employee.FindSet then begin
            repeat
                GeneratedEmployeeNoString := '';
                GeneratedEmployeeNameString := '';
                GeneratedEmployeeNoString := Employee."No.";
                GeneratedEmployeeNameString := Employee."Full Name";
                CountNoEmployees += 1;
                CombinedGeneratedString += Format(CountNoEmployees) + '. ' +
                                           '<b>Employee No. :</b>' + GeneratedEmployeeNoString + '. <b>Name: </b>' + GeneratedEmployeeNameString + '<br>';
                UserSetup.Reset();
                UserSetup.SetRange("Head of Department", Employee."Global Dimension 1 Code");
                if UserSetup.FindFirst() then
                    HODtoCC += UserSetup."E-Mail" + ';';
            until Employee.Next = 0;
            ;
        end;

        if CombinedGeneratedString <> '' then begin
            UserSetup.Reset();
            UserSetup.SetRange("Is HR Admin", true);
            if UserSetup.FindSet then begin
                repeat
                    Employee.Reset();
                    Employee.SetRange("No.", UserSetup."Employee No.");
                    if Employee.FindFirst() then begin
                        ReceiverName := Employee."Full Name";
                        Recipients.Add(UserSetup."E-Mail");
                        Recipients.Add(HODtoCC);
                    end;
                    Subject := 'Probation Period Expiry';
                    Body := 'Hello ' + Employee."Full Name" + '<br> The Following employee(s) probation periods are due to expire in <b>' +
                          Format(HumanResourcesSetup."Probation Notifications") + '(s)</b> Time<br>' +
                         CombinedGeneratedString + '<br> This is a system generated email please do not reply to it <br> Regards';
                    if CombinedGeneratedString <> '' then
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recipients, Subject, Body);
                until UserSetup.Next = 0;
            end;
        end;
    end;
}

