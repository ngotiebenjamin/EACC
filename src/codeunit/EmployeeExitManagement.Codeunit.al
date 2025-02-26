codeunit 52203448 "Employee Exit Management"
{
    // sect


    trigger OnRun()
    begin
        //IanGetNextSequence('');
    end;

    procedure IanGenerateClearanceForm(var EmployeeExit: Record "Employee Exit"): Code[20]
    var
        ExitClearanceForm: Record "Exit Clearance Form";
        "No. Series": Codeunit "No. Series";
        HumanResourcesSetup: Record "Human Resources Setup";
        LabItems: Record "Lab Items";
        LabExitForm: Record "Lab Exit Form";
        FormNo: Code[20];
        ClearingStaff: Record "Clearing Staff";
        EmployeeClearingStaff: Record "Employee Clearing Staff";
        MiscArticleInformation: Record "Misc. Article Information";
        ExitCompanyAssets: Record "Exit Company Assets";
        UserSetup: Record "User Setup";
        Employee: array[2] of Record Employee;
    begin
        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField("Exit Form Nos.");

        ExitClearanceForm.Reset();
        ExitClearanceForm.SetRange("Exit No", EmployeeExit."Exit No");
        if ExitClearanceForm.FindFirst() then
            Error('Employee clearance form no. %1 has already been generated', ExitClearanceForm."Form No");

        ExitClearanceForm.Init;
        FormNo := "No. Series".GetNextNo(HumanResourcesSetup."Exit Form Nos.", 0D, true);
        ExitClearanceForm."Form No" := FormNo;
        ExitClearanceForm."Exit No" := EmployeeExit."Exit No";
        ExitClearanceForm."Employee No" := EmployeeExit."Employee No";
        ExitClearanceForm."Employee Name" := EmployeeExit."Employee Name";
        ExitClearanceForm."Global Dimension 1 Code" := EmployeeExit."Global Dimension 1 Code";
        ExitClearanceForm."Global Dimension 2 Code" := EmployeeExit."Global Dimension 2 Code";
        ExitClearanceForm."Global Dimension 3 Code" := EmployeeExit."Global Dimension 3 Code";
        ExitClearanceForm."Global Dimension 4 Code" := EmployeeExit."Global Dimension 4 Code";
      //  ExitClearanceForm.Cleared :=false;
        ExitClearanceForm.Insert;

        LabExitForm.Reset();
        if LabItems.FindSet then begin
            repeat
                LabExitForm.Init;
                LabExitForm."Employee no" := EmployeeExit."Employee No";
                LabExitForm."Exit no" := EmployeeExit."Exit No";
                LabExitForm."Lab Item" := LabItems."Item Description";
                LabExitForm."Line No" := LabExitForm.Count + 1;
                LabExitForm.Insert;
            until LabItems.Next = 0;
        end;

        ClearingStaff.Reset();
        //ClearingStaff.SETFILTER("Employee No",'<>%1','');
        if ClearingStaff.FindSet then begin
            repeat
                if not (ClearingStaff.Section in [ClearingStaff.Section::" "]) then begin
                    EmployeeClearingStaff.Init;
                    EmployeeClearingStaff."Employee No" := EmployeeExit."Employee No";
                    EmployeeClearingStaff."Exit No" := EmployeeExit."Exit No";
                    EmployeeClearingStaff."Form No" := FormNo;
                    if EmployeeClearingStaff.Section in [EmployeeClearingStaff.Section::HOD] then begin
                        Employee[1].Get(EmployeeExit."Employee No");
                        UserSetup.Reset();
                        UserSetup.SetRange("Head of Department", Employee[1]."Global Dimension 2 Code");
                        UserSetup.findfirst();
                        Employee[2].Get(UserSetup."Employee No.");
                        EmployeeClearingStaff."Clearing Employee" := Employee[2]."No.";
                        EmployeeClearingStaff."Clearing Employee Name" := Employee[2]."Full Name";
                    end else begin
                        EmployeeClearingStaff."Clearing Employee" := ClearingStaff."Employee No";
                        EmployeeClearingStaff."Clearing Employee Name" := ClearingStaff."Employee Name";
                    end;
                    EmployeeClearingStaff.Section := ClearingStaff.Section;
                    EmployeeClearingStaff.Status := EmployeeClearingStaff.Status::Pending;
                    EmployeeClearingStaff.Sequence := ClearingStaff.Sequence;
                    EmployeeClearingStaff.Insert;
                end;
            until ClearingStaff.Next = 0;
        end;


        // MiscArticleInformation.Reset();
        // MiscArticleInformation.SETRANGE("Employee No.",EmployeeExit."Employee No");
        // IF MiscArticleInformation.FINDSET THEN
        //  BEGIN
        //    REPEAT
        //      ExitCompanyAssets.INIT;
        //      ExitCompanyAssets.TRANSFERFIELDS(MiscArticleInformation);
        //      ExitCompanyAssets."Exit no":=EmployeeExit."Exit No";
        //      ExitCompanyAssets.INSERT;
        //    UNTIL MiscArticleInformation.NEXT=0;
        //  END;

        exit(FormNo);
    end;

    //[Scope('Personalization')]
    procedure IanSendToStoreForClearance(ExitNo: Code[20]; FormNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        ExitForm: Record "Exit Clearance Form";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        UserSetup: Record "User Setup";
        EmployeeClearingStaff: Record "Employee Clearing Staff";
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        if ExitForm.Get(FormNo) then begin
            EmployeeClearingStaff.Reset();
            EmployeeClearingStaff.SetRange("Exit No", ExitNo);
            EmployeeClearingStaff.SetRange("Form No", FormNo);
            EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Store);
            EmployeeClearingStaff.findfirst();

            EmployeeClearingStaff.Status := EmployeeClearingStaff.Status::"In Progress";
            EmployeeClearingStaff.Modify(true);

            ExitForm."Action ID" := ExitForm."Action ID"::Store;
            ExitForm."Responsible Employee" := EmployeeClearingStaff."Clearing Employee";
            if ExitForm.Modify(true) then begin
                if SendEmail then begin
                    EmployeeClearingStaff.Reset();
                    EmployeeClearingStaff.SetRange("Exit No", ExitNo);
                    EmployeeClearingStaff.SetRange("Form No", FormNo);
                    EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Store);
                    EmployeeClearingStaff.findfirst();
                    if Employee.Get(EmployeeClearingStaff."Clearing Employee") then begin
                        Recepient.Add(Employee."Company E-Mail");


                        Subject := 'Store Clearance';
                        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(ExitForm."Employee Name") +
                              ' has sent their clearance form to the store for clearance. <br>Kindly follow the Link below to clear: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendToLibraryForClearance(ExitNo: Code[20]; FormNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        ExitForm: Record "Exit Clearance Form";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        UserSetup: Record "User Setup";
        EmployeeClearingStaff: Record "Employee Clearing Staff";
        Employee: Record Employee;

        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        if ExitForm.Get(FormNo) then begin
            EmployeeClearingStaff.Reset();
            EmployeeClearingStaff.SetRange("Exit No", ExitNo);
            EmployeeClearingStaff.SetRange("Form No", FormNo);
            EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Library);
            EmployeeClearingStaff.findfirst();

            EmployeeClearingStaff.Status := EmployeeClearingStaff.Status::"In Progress";
            EmployeeClearingStaff.Modify(true);

            ExitForm."Action ID" := ExitForm."Action ID"::Library;
            ExitForm."Responsible Employee" := EmployeeClearingStaff."Clearing Employee";
            if ExitForm.Modify(true) then begin
                if SendEmail then begin
                    if Employee.Get(EmployeeClearingStaff."Clearing Employee") then begin

                        Recepient.Add(Employee."Company E-Mail");


                        Subject := 'Library Clearance';
                        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(ExitForm."Employee Name") +
                              ' has sent their clearance form to the library for clearance. <br>Kindly follow the Link below to clear: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendToArchiveForClearance(ExitNo: Code[20]; FormNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        ExitForm: Record "Exit Clearance Form";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        UserSetup: Record "User Setup";
        EmployeeClearingStaff: Record "Employee Clearing Staff";
        Employee: Record Employee;

        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        if ExitForm.Get(FormNo) then begin
            EmployeeClearingStaff.Reset();
            EmployeeClearingStaff.SetRange("Exit No", ExitNo);
            EmployeeClearingStaff.SetRange("Form No", FormNo);
            EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Archives);
            EmployeeClearingStaff.findfirst();

            EmployeeClearingStaff.Status := EmployeeClearingStaff.Status::"In Progress";
            EmployeeClearingStaff.Modify(true);

            ExitForm."Action ID" := ExitForm."Action ID"::Archives;
            ExitForm."Responsible Employee" := EmployeeClearingStaff."Clearing Employee";
            if ExitForm.Modify(true) then begin
                if SendEmail then begin
                    EmployeeClearingStaff.Reset();
                    EmployeeClearingStaff.SetRange("Exit No", ExitNo);
                    EmployeeClearingStaff.SetRange("Form No", FormNo);
                    EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Archives);
                    EmployeeClearingStaff.findfirst();
                    if Employee.Get(EmployeeClearingStaff."Clearing Employee") then begin

                        Recepient.Add(Employee."Company E-Mail");


                        Subject := 'Archive Clearance';
                        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(ExitForm."Employee Name") +
                              ' has sent their clearance form to archives for clearance. <br>Kindly follow the Link below to clear: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendToLabForClearance(ExitNo: Code[20]; FormNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        ExitForm: Record "Exit Clearance Form";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        UserSetup: Record "User Setup";
        EmployeeClearingStaff: Record "Employee Clearing Staff";
        Employee: Record Employee;

        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        if ExitForm.Get(FormNo) then begin
            EmployeeClearingStaff.Reset();
            EmployeeClearingStaff.SetRange("Exit No", ExitNo);
            EmployeeClearingStaff.SetRange("Form No", FormNo);
            EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Lab);
            EmployeeClearingStaff.findfirst();

            EmployeeClearingStaff.Status := EmployeeClearingStaff.Status::"In Progress";
            EmployeeClearingStaff.Modify(true);


            ExitForm."Action ID" := ExitForm."Action ID"::Lab;
            ExitForm."Responsible Employee" := EmployeeClearingStaff."Clearing Employee";
            if ExitForm.Modify(true) then begin
                if SendEmail then begin
                    if Employee.Get(EmployeeClearingStaff."Clearing Employee") then begin

                        Recepient.Add(Employee."Company E-Mail");


                        Subject := 'Lab Clearance';
                        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(ExitForm."Employee Name") +
                              ' has sent their clearance form to the Lab for clearance. <br>Kindly follow the Link below to clear: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendToAssetForClearance(ExitNo: Code[20]; FormNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        ExitForm: Record "Exit Clearance Form";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        UserSetup: Record "User Setup";
        EmployeeClearingStaff: Record "Employee Clearing Staff";
        Employee: Record Employee;

        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        if ExitForm.Get(FormNo) then begin
            EmployeeClearingStaff.Reset();
            EmployeeClearingStaff.SetRange("Exit No", ExitNo);
            EmployeeClearingStaff.SetRange("Form No", FormNo);
            EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Assets);
            EmployeeClearingStaff.findfirst();

            EmployeeClearingStaff.Status := EmployeeClearingStaff.Status::"In Progress";
            EmployeeClearingStaff.Modify(true);

            ExitForm."Action ID" := ExitForm."Action ID"::Assets;
            ExitForm."Responsible Employee" := EmployeeClearingStaff."Clearing Employee";
            if ExitForm.Modify(true) then begin
                if SendEmail then begin
                    if Employee.Get(EmployeeClearingStaff."Clearing Employee") then begin

                        Recepient.Add(Employee."Company E-Mail");


                        Subject := 'Health & Safety Clearance';
                        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(ExitForm."Employee Name") +
                              ' has sent their clearance form to for clearance of any assigned company assets. <br>Kindly follow the Link below to clear: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanClearSection(ExitNo: Code[20]; FormNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text)
    var
        ExitForm: Record "Exit Clearance Form";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        UserSetup: Record "User Setup";
        EmployeeClearingStaff: Record "Employee Clearing Staff";
        Employee: Record Employee;

        IanSoftFactory: Codeunit IanSoftFactory;
        EmployeeCopy: Record Employee;
        ClearanceSection: Text;
        IsExecutiveDirector: Boolean;

    begin
        if ExitForm.Get(FormNo) then begin
            IsExecutiveDirector := false;
            EmployeeClearingStaff.Reset();
            EmployeeClearingStaff.SetRange("Exit No", ExitNo);
            EmployeeClearingStaff.SetRange("Form No", FormNo);
            if ExitForm."Action ID" in [ExitForm."Action ID"::Store] then
                EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Store);
            if ExitForm."Action ID" in [ExitForm."Action ID"::Lab] then
                EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Lab);
            if ExitForm."Action ID" in [ExitForm."Action ID"::Library] then
                EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Library);
            if ExitForm."Action ID" in [ExitForm."Action ID"::Archives] then
                EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Archives);
            if ExitForm."Action ID" in [ExitForm."Action ID"::Assets] then
                EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Assets);
            if ExitForm."Action ID" in [ExitForm."Action ID"::ICT] then
                EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::ICT);
            if ExitForm."Action ID" in [ExitForm."Action ID"::HOD] then
                EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::HOD);
            if ExitForm."Action ID" in [ExitForm."Action ID"::"Human Resources"] then
                EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::"Human Resources");
            if ExitForm."Action ID" in [ExitForm."Action ID"::"Deputy Center Director"] then begin
                EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::"Deputy Center Director");
                IsExecutiveDirector := true;
            end;
            if ExitForm."Action ID" in [ExitForm."Action ID"::Security] then
                EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Security);
            if ExitForm."Action ID" in [ExitForm."Action ID"::Payroll] then
                EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Payroll);
            if ExitForm."Action ID" in [ExitForm."Action ID"::"Personal Account"] then
                EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::"Personal Account");
            if ExitForm."Action ID" in [ExitForm."Action ID"::Training] then
                EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Training);
            EmployeeClearingStaff.findfirst();

            EmployeeClearingStaff.Status := EmployeeClearingStaff.Status::Cleared;
            EmployeeClearingStaff."Date Cleared" := Today;
            EmployeeClearingStaff.Modify(true);

            ExitForm."Action ID" := ExitForm."Action ID"::" ";
            ExitForm."Responsible Employee" := '';
            if ExitForm.Modify(true) then begin
                if SendEmail and not IsExecutiveDirector then begin
                    if Employee.Get(ExitForm."Employee No") then begin
                        if EmployeeClearingStaff.Section in [EmployeeClearingStaff.Section::Assets] then
                            ClearanceSection := 'Health and safety'
                        else
                            ClearanceSection := Format(EmployeeClearingStaff.Section);

                        Recepient.Add(Employee."Company E-Mail");


                        Subject := 'Clearance Form';
                        EmployeeCopy.Get(EmployeeClearingStaff."Clearing Employee");
                        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(EmployeeCopy."Full Name") +
                              ' has cleared your clearance form for section ' + ClearanceSection +
                               '<br>Kindly follow the Link below : <br>' +
                              Format(ApprovalURL) + ' to send it to the next section' +
                              '<br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
                if SendEmail and IsExecutiveDirector then begin
                    if Employee.Get(ExitForm."Employee No") then begin

                        Recepient.Add(Employee."Company E-Mail");
                        Subject := 'Clearance Completion';
                        EmployeeCopy.Get(EmployeeClearingStaff."Clearing Employee");
                        Body := 'Dear ' + Format(Employee."First Name") + ' <br><br>' + Format(EmployeeCopy."Full Name") +
                              ' has cleared your clearance form for last section ' +
                              '<br>This marks the end of your clearance process. <br>' +
                              ' We would like to commend you for conducting this excercise' +
                              '<br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards<br>Human Resources Department';
                        UserSetup.Reset();
                        UserSetup.SetRange("Clearance Notification", true);
                        UserSetup.SetFilter("E-Mail", '<>%1', '');
                        if UserSetup.FindSet then begin
                            repeat
                                Recepient.Add(UserSetup."E-Mail");
                            until UserSetup.Next = 0;
                        end;
                        if EmployeeCopy.Get(Employee."Manager No.") then
                            Recepient.Add(EmployeeCopy."Company E-Mail");
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanGenenerateClearanceFormPortal(ExitNo: Code[20]): Code[50]
    var
        EmployeeExitVar: Record "Employee Exit";
    begin
        if EmployeeExitVar.Get(ExitNo) then begin
            exit(IanGenerateClearanceForm(EmployeeExitVar));
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendToICTForClearance(ExitNo: Code[20]; FormNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        ExitForm: Record "Exit Clearance Form";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        UserSetup: Record "User Setup";
        EmployeeClearingStaff: Record "Employee Clearing Staff";
        Employee: Record Employee;

        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        if ExitForm.Get(FormNo) then begin
            EmployeeClearingStaff.Reset();
            EmployeeClearingStaff.SetRange("Exit No", ExitNo);
            EmployeeClearingStaff.SetRange("Form No", FormNo);
            EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::ICT);
            EmployeeClearingStaff.findfirst();

            EmployeeClearingStaff.Status := EmployeeClearingStaff.Status::"In Progress";
            EmployeeClearingStaff.Modify(true);

            ExitForm."Action ID" := ExitForm."Action ID"::ICT;
            ExitForm."Responsible Employee" := EmployeeClearingStaff."Clearing Employee";
            if ExitForm.Modify(true) then begin
                if SendEmail then begin
                    if Employee.Get(EmployeeClearingStaff."Clearing Employee") then begin

                        Recepient.Add(Employee."Company E-Mail");


                        Subject := 'ICT Clearance';
                        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(ExitForm."Employee Name") +
                              ' has sent their clearance form to for clearance of any assigned ICT assets. <br>Kindly follow the Link below to clear: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendToSecurityForClearance(ExitNo: Code[20]; FormNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        ExitForm: Record "Exit Clearance Form";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        UserSetup: Record "User Setup";
        EmployeeClearingStaff: Record "Employee Clearing Staff";
        Employee: Record Employee;

        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        if ExitForm.Get(FormNo) then begin
            EmployeeClearingStaff.Reset();
            EmployeeClearingStaff.SetRange("Exit No", ExitNo);
            EmployeeClearingStaff.SetRange("Form No", FormNo);
            EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Security);
            EmployeeClearingStaff.findfirst();

            EmployeeClearingStaff.Status := EmployeeClearingStaff.Status::"In Progress";
            EmployeeClearingStaff.Modify(true);

            ExitForm."Action ID" := ExitForm."Action ID"::Security;
            ExitForm."Responsible Employee" := EmployeeClearingStaff."Clearing Employee";
            if ExitForm.Modify(true) then begin
                if SendEmail then begin
                    if Employee.Get(EmployeeClearingStaff."Clearing Employee") then begin

                        Recepient.Add(Employee."Company E-Mail");


                        Subject := 'Security Clearance';
                        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(ExitForm."Employee Name") +
                              ' has sent their clearance form to security for clearance. <br>Kindly follow the Link below to clear: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendToPayrollForClearance(ExitNo: Code[20]; FormNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        ExitForm: Record "Exit Clearance Form";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        UserSetup: Record "User Setup";
        EmployeeClearingStaff: Record "Employee Clearing Staff";
        Employee: Record Employee;

        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        if ExitForm.Get(FormNo) then begin
            EmployeeClearingStaff.Reset();
            EmployeeClearingStaff.SetRange("Exit No", ExitNo);
            EmployeeClearingStaff.SetRange("Form No", FormNo);
            EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Payroll);
            EmployeeClearingStaff.findfirst();

            EmployeeClearingStaff.Status := EmployeeClearingStaff.Status::"In Progress";
            EmployeeClearingStaff.Modify(true);

            ExitForm."Action ID" := ExitForm."Action ID"::Payroll;
            ExitForm."Responsible Employee" := EmployeeClearingStaff."Clearing Employee";
            if ExitForm.Modify(true) then begin
                if SendEmail then begin
                    EmployeeClearingStaff.Reset();
                    EmployeeClearingStaff.SetRange("Exit No", ExitNo);
                    EmployeeClearingStaff.SetRange("Form No", FormNo);
                    EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Archives);
                    EmployeeClearingStaff.findfirst();
                    if Employee.Get(EmployeeClearingStaff."Clearing Employee") then begin

                        Recepient.Add(Employee."Company E-Mail");


                        Subject := 'Archive Clearance';
                        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(ExitForm."Employee Name") +
                              ' has sent their clearance form to archives for clearance. <br>Kindly follow the Link below to clear: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendToTrainingForClearance(ExitNo: Code[20]; FormNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        ExitForm: Record "Exit Clearance Form";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        UserSetup: Record "User Setup";
        EmployeeClearingStaff: Record "Employee Clearing Staff";
        Employee: Record Employee;

        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        if ExitForm.Get(FormNo) then begin
            EmployeeClearingStaff.Reset();
            EmployeeClearingStaff.SetRange("Exit No", ExitNo);
            EmployeeClearingStaff.SetRange("Form No", FormNo);
            EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Training);
            EmployeeClearingStaff.findfirst();

            EmployeeClearingStaff.Status := EmployeeClearingStaff.Status::"In Progress";
            EmployeeClearingStaff.Modify(true);


            ExitForm."Action ID" := ExitForm."Action ID"::Training;
            ExitForm."Responsible Employee" := EmployeeClearingStaff."Clearing Employee";
            if ExitForm.Modify(true) then begin
                if SendEmail then begin
                    if Employee.Get(EmployeeClearingStaff."Clearing Employee") then begin

                        Recepient.Add(Employee."Company E-Mail");


                        Subject := 'Training Clearance';
                        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(ExitForm."Employee Name") +
                              ' has sent their clearance form to the Lab for clearance. <br>Kindly follow the Link below to clear: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendToPersonalAccountForClearance(ExitNo: Code[20]; FormNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        ExitForm: Record "Exit Clearance Form";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        UserSetup: Record "User Setup";
        EmployeeClearingStaff: Record "Employee Clearing Staff";
        Employee: Record Employee;

        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        if ExitForm.Get(FormNo) then begin
            EmployeeClearingStaff.Reset();
            EmployeeClearingStaff.SetRange("Exit No", ExitNo);
            EmployeeClearingStaff.SetRange("Form No", FormNo);
            EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::"Personal Account");
            EmployeeClearingStaff.findfirst();

            EmployeeClearingStaff.Status := EmployeeClearingStaff.Status::"In Progress";
            EmployeeClearingStaff.Modify(true);

            ExitForm."Action ID" := ExitForm."Action ID"::"Personal Account";
            ExitForm."Responsible Employee" := EmployeeClearingStaff."Clearing Employee";
            if ExitForm.Modify(true) then begin
                if SendEmail then begin
                    if Employee.Get(EmployeeClearingStaff."Clearing Employee") then begin

                        Recepient.Add(Employee."Company E-Mail");


                        Subject := 'Personal Account Clearance';
                        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(ExitForm."Employee Name") +
                              ' has sent their clearance form to for clearance in the personal accounts section. <br>Kindly follow the Link below to clear: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendToHODForClearance(ExitNo: Code[20]; FormNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        ExitForm: Record "Exit Clearance Form";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        UserSetup: Record "User Setup";
        EmployeeClearingStaff: Record "Employee Clearing Staff";
        Employee: Record Employee;

        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        if ExitForm.Get(FormNo) then begin
            EmployeeClearingStaff.Reset();
            EmployeeClearingStaff.SetRange("Exit No", ExitNo);
            EmployeeClearingStaff.SetRange("Form No", FormNo);
            EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::HOD);
            EmployeeClearingStaff.findfirst();

            EmployeeClearingStaff.Status := EmployeeClearingStaff.Status::"In Progress";
            EmployeeClearingStaff.Modify(true);

            ExitForm."Action ID" := ExitForm."Action ID"::HOD;
            ExitForm."Responsible Employee" := EmployeeClearingStaff."Clearing Employee";
            if ExitForm.Modify(true) then begin
                if SendEmail then begin
                    EmployeeClearingStaff.Reset();
                    EmployeeClearingStaff.SetRange("Exit No", ExitNo);
                    EmployeeClearingStaff.SetRange("Form No", FormNo);
                    EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::Archives);
                    EmployeeClearingStaff.findfirst();
                    if Employee.Get(EmployeeClearingStaff."Clearing Employee") then begin

                        Recepient.Add(Employee."Company E-Mail");


                        Subject := 'HOD Clearance';
                        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(ExitForm."Employee Name") +
                              ' has sent their clearance form to the HOD for clearance. <br>Kindly follow the Link below to clear: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSendToHRForClearance(ExitNo: Code[20]; FormNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        ExitForm: Record "Exit Clearance Form";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        UserSetup: Record "User Setup";
        EmployeeClearingStaff: Record "Employee Clearing Staff";
        Employee: Record Employee;

        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        if ExitForm.Get(FormNo) then begin
            EmployeeClearingStaff.Reset();
            EmployeeClearingStaff.SetRange("Exit No", ExitNo);
            EmployeeClearingStaff.SetRange("Form No", FormNo);
            EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::"Human Resources");
            EmployeeClearingStaff.findfirst();

            EmployeeClearingStaff.Status := EmployeeClearingStaff.Status::"In Progress";
            EmployeeClearingStaff.Modify(true);


            ExitForm."Action ID" := ExitForm."Action ID"::"Human Resources";
            ExitForm."Responsible Employee" := EmployeeClearingStaff."Clearing Employee";
            if ExitForm.Modify(true) then begin
                if SendEmail then begin
                    if Employee.Get(EmployeeClearingStaff."Clearing Employee") then begin

                        Recepient.Add(Employee."Company E-Mail");


                        Subject := 'Human Resources Clearance';
                        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(ExitForm."Employee Name") +
                              ' has sent their clearance form to human resources for clearance. <br>Kindly follow the Link below to clear: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanGetNextSequence(FormNo: Code[20]): Text
    var
        ExitClearanceForm: Record "Employee Clearing Staff";
    begin
        ExitClearanceForm.Reset();
        ExitClearanceForm.SetRange("Form No", FormNo);
        ExitClearanceForm.SetRange(Status, ExitClearanceForm.Status::"In Progress");
        ExitClearanceForm.SetCurrentKey(Sequence);
        ExitClearanceForm.SetAscending(Sequence, true);
        if ExitClearanceForm.FindFirst() then
            exit(Format(''));

        ExitClearanceForm.Reset();
        ExitClearanceForm.SetRange("Form No", FormNo);
        ExitClearanceForm.SetRange(Status, ExitClearanceForm.Status::Pending);
        ExitClearanceForm.SetCurrentKey(Sequence);
        ExitClearanceForm.SetAscending(Sequence, true);
        if ExitClearanceForm.FindFirst() then
            exit(Format(ExitClearanceForm.Section))
    end;

    //[Scope('Personalization')]
    procedure IanSendToEDForClearance(ExitNo: Code[20]; FormNo: Code[20]; SendEmail: Boolean; ApprovalURL: Text): Boolean
    var
        ExitForm: Record "Exit Clearance Form";
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        UserSetup: Record "User Setup";
        EmployeeClearingStaff: Record "Employee Clearing Staff";
        Employee: Record Employee;

        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        if ExitForm.Get(FormNo) then begin
            EmployeeClearingStaff.Reset();
            EmployeeClearingStaff.SetRange("Exit No", ExitNo);
            EmployeeClearingStaff.SetRange("Form No", FormNo);
            EmployeeClearingStaff.SetRange(Section, EmployeeClearingStaff.Section::"Deputy Center Director");
            EmployeeClearingStaff.findfirst();

            EmployeeClearingStaff.Status := EmployeeClearingStaff.Status::"In Progress";
            EmployeeClearingStaff.Modify(true);


            ExitForm."Action ID" := ExitForm."Action ID"::"Deputy Center Director";
            ExitForm."Responsible Employee" := EmployeeClearingStaff."Clearing Employee";
            if ExitForm.Modify(true) then begin
                if SendEmail then begin
                    if Employee.Get(EmployeeClearingStaff."Clearing Employee") then begin

                        Recepient.Add(Employee."Company E-Mail");


                        Subject := 'Executive Director Clearance';
                        Body := 'Dear ' + Format(Employee."Full Name") + ' <br><br>' + Format(ExitForm."Employee Name") +
                              ' has sent their clearance form to the executive director office for clearance. <br>Kindly follow the Link below to clear: <br>' +
                              Format(ApprovalURL) + ' <br><br>This is a system generated E-mail, do not reply to it<br> Kind Regards';
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleaseEmployeeExit', '', false, false)]
    local procedure IanGenerateQuiz(var EmployeeExit: Record "Employee Exit")
    var
        ExitInterviewQuiz: Record "Exit Interview Quiz";
        ExitQuizHeader: Record "Exit Quiz Header";
        ExitQuizLines: array[2] of Record "Exit Quiz Lines";
        HumanResourcesSetup: Record "Human Resources Setup";
        "No. Series": Codeunit "No. Series";
        QuizNo: Code[20];
    begin
        HumanResourcesSetup.Get;
        QuizNo := "No. Series".GetNextNo(HumanResourcesSetup."Quiz Nos.", Today, true);

        ExitQuizHeader.Init;
        ExitQuizHeader."Quiz No." := QuizNo;
        ExitQuizHeader."Exit No." := EmployeeExit."Exit No";
        ExitQuizHeader."Employee No." := EmployeeExit."Employee No";
        ExitQuizHeader."Employee Name" := EmployeeExit."Employee Name";
        ExitQuizHeader."Global Dimension 1 Code" := EmployeeExit."Global Dimension 1 Code";
        ExitQuizHeader."Global Dimension 2 Code" := EmployeeExit."Global Dimension 2 Code";
        ExitQuizHeader.Status := ExitQuizHeader.Status::New;
        ExitQuizHeader."Date Generated" := CreateDateTime(Today, Time);
        ExitQuizHeader."Generated By" := UserId;
        if ExitQuizHeader.Insert then begin
            ExitInterviewQuiz.Reset();
            if ExitInterviewQuiz.FindSet then begin
                repeat
                    ExitQuizLines[1].Init;
                    ExitQuizLines[1]."Exit No." := EmployeeExit."Exit No";
                    ExitQuizLines[1]."Employee No." := EmployeeExit."Employee No";
                    ExitQuizLines[1]."Quiz No." := QuizNo;
                    ExitQuizLines[2].Reset();
                    ExitQuizLines[2].SetCurrentKey("Line No", "Exit No.");
                    ExitQuizLines[2].SetAscending("Line No", true);
                    if ExitQuizLines[2].FindLast then
                        ExitQuizLines[1]."Line No" := ExitQuizLines[2]."Line No" + 1
                    else
                        ExitQuizLines[1]."Line No" := 1;
                    ExitQuizLines[1].Question := ExitInterviewQuiz.Question;
                    ExitQuizLines[1].Insert;
                until ExitInterviewQuiz.Next = 0;
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSubmitQuiz(QuizNo: Code[20]): Boolean
    var
        ExitQuizHeader: Record "Exit Quiz Header";
        ExitQuizLines: Record "Exit Quiz Lines";

        UserSetup: Record "User Setup";

        SenderName: Text;
        SenderAddress: Text;
        Recipient: list of [Text];
        Subject: Text;
        Body: Text;
        IansoftFactory: Codeunit IanSoftFactory;
        Employee: Record Employee;
    begin
        ExitQuizHeader.Get(QuizNo);
        ExitQuizLines.Reset();
        ExitQuizLines.SetRange("Quiz No.", QuizNo);
        ExitQuizLines.SetFilter(Question, '<>%1', '');
        ExitQuizLines.SetFilter(Answer, '%1', '');
        if ExitQuizLines.FindFirst() then
            Error('You have not answered this question [%1]', ExitQuizLines.Question);

        ExitQuizHeader.Status := ExitQuizHeader.Status::Submited;
        ExitQuizHeader."Date Submited" := CreateDateTime(Today, Time);
        if ExitQuizHeader.Modify then begin
            Employee.Get(ExitQuizHeader."Employee No.");
            Recipient.Add(Employee."Company E-Mail");
            Subject := 'Exit Interview';
            Body := 'Dear ' + Employee."First Name" +
                  '<br><br>You have successfully completed your exit interview, <br><br>We thank you for your services offered to the program' +
                  '<br><br>Kind regards<br>Human Resources Department';

            UserSetup.Reset();
            UserSetup.SetRange("Notify on Contract Renewal", true);
            if UserSetup.FindFirst() then
                repeat
                    Recipient.Add(UserSetup."E-Mail");
                until UserSetup.Next = 0;
            IansoftFactory.IanSendEmailWithoutAttachement(Recipient, Subject, Body);
        end;

        exit(true);
    end;

    Procedure IanNullifyEmployeeExit(EmployeeExit: Record "Employee Exit")
    var
    Emp: Record Employee;
    begin
        if EmployeeExit."Date of Exit" < Today then
            Error('Employee %1 has already exited on %2', EmployeeExit."Employee No", EmployeeExit."Date of Exit");
        EmployeeExit.TestField(Status,EmployeeExit.Status::Approved);
        emp.Get(EmployeeExit."Employee No");
        emp."Serving Notice" := false;
        emp.Modify(true);
        EmployeeExit.Validate(Status,EmployeeExit.Status::Nullified);
        employeeexit.Validate("Waive Notice",true);
        if EmployeeExit.Modify() then
        Message('Successfully nullified');
    end;
}

