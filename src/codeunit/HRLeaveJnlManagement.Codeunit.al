codeunit 52203458 "HR Leave Jnl Management"
{
    Permissions = TableData "Insurance Journal Template" = imd,
                  TableData "Insurance Journal Batch" = imd;

    trigger OnRun()
    begin
        Error('');
    end;

    var
        Text000: Label 'Leave';
        Text001: Label 'Leave Journal';
        Text002: Label 'DEFAULT';
        Text003: Label 'Default Journal';
        OldInsuranceNo: Code[20];
        OldFANo: Code[20];
        OpenFromBatch: Boolean;

    procedure TemplateSelection(FormID: Integer; var InsuranceJnlLine: Record "Leave Journal Line"; var JnlSelected: Boolean)
    var
        InsuranceJnlTempl: Record "Leave Journal Template";
        HrLeaveJournal: Record "Leave Journal Line";
    begin
        JnlSelected := true;

        InsuranceJnlTempl.Reset();
        InsuranceJnlTempl.SetRange(Name, Text000);
        if InsuranceJnlTempl.Find('-') then begin
            InsuranceJnlTempl.Delete;
        end;

        InsuranceJnlTempl.Reset();
        InsuranceJnlTempl.SetRange("Form ID", FormID);

        case InsuranceJnlTempl.Count of

            0:

                begin
                    InsuranceJnlTempl.Init;
                    InsuranceJnlTempl.Name := Text000;
                    InsuranceJnlTempl.Description := Text001;
                    InsuranceJnlTempl.Validate("Form ID");
                    InsuranceJnlTempl.Insert;
                    Commit;
                end;

            1:
                InsuranceJnlTempl.Find('-');

            else
                JnlSelected := PAGE.RunModal(0, InsuranceJnlTempl) = ACTION::LookupOK;
        end;
        if JnlSelected then begin
            InsuranceJnlLine.FilterGroup := 2;
            InsuranceJnlLine.SetRange("Journal Template Name", InsuranceJnlTempl.Name);
            InsuranceJnlLine.FilterGroup := 0;
            if OpenFromBatch then begin
                InsuranceJnlLine."Journal Template Name" := '';
                PAGE.Run(InsuranceJnlTempl."Form ID", InsuranceJnlLine);
            end;
        end;
    end;

    procedure TemplateSelectionFromBatch(var InsuranceJnlBatch: Record "Insurance Journal Batch")
    var
        InsuranceJnlLine: Record "Leave Journal Line";
        InsuranceJnlTempl: Record "Leave Journal Template";
        JnlSelected: Boolean;
    begin
        OpenFromBatch := true;
        InsuranceJnlTempl.Get(InsuranceJnlBatch."Journal Template Name");
        InsuranceJnlTempl.TestField("Form ID");
        InsuranceJnlBatch.TestField(Name);

        InsuranceJnlLine.FilterGroup := 2;
        InsuranceJnlLine.SetRange("Journal Template Name", InsuranceJnlTempl.Name);
        InsuranceJnlLine.FilterGroup := 0;

        InsuranceJnlLine."Journal Template Name" := '';
        InsuranceJnlLine."Journal Batch Name" := InsuranceJnlBatch.Name;
        PAGE.Run(InsuranceJnlTempl."Form ID", InsuranceJnlLine);
    end;

    procedure OpenJournal(var CurrentJnlBatchName: Code[10]; var InsuranceJnlLine: Record "Leave Journal Line")
    begin
        CheckTemplateName(InsuranceJnlLine.GetRangeMax("Journal Template Name"), CurrentJnlBatchName);
        InsuranceJnlLine.FilterGroup := 2;
        InsuranceJnlLine.SetRange("Journal Batch Name", CurrentJnlBatchName);
        InsuranceJnlLine.FilterGroup := 0;
    end;

    procedure OpenJnlBatch(var InsuranceJnlBatch: Record "Leave Journal Batch")
    var
        InsuranceJnlTemplate: Record "Leave Journal Template";
        InsuranceJnlLine: Record "Leave Journal Line";
        JnlSelected: Boolean;
    begin
        if InsuranceJnlBatch.GetFilter("Journal Template Name") <> '' then
            exit;
        InsuranceJnlBatch.FilterGroup(2);
        if InsuranceJnlBatch.GetFilter("Journal Template Name") <> '' then begin
            InsuranceJnlBatch.FilterGroup(0);
            exit;
        end;
        InsuranceJnlBatch.FilterGroup(0);

        if not InsuranceJnlBatch.Find('-') then begin
            if not InsuranceJnlTemplate.Find('-') then
                TemplateSelection(0, InsuranceJnlLine, JnlSelected);
            if InsuranceJnlTemplate.Find('-') then
                CheckTemplateName(InsuranceJnlTemplate.Name, InsuranceJnlBatch.Name);
        end;
        InsuranceJnlBatch.Find('-');
        JnlSelected := true;
        if InsuranceJnlBatch.GetFilter("Journal Template Name") <> '' then
            InsuranceJnlTemplate.SetRange(Name, InsuranceJnlBatch.GetFilter("Journal Template Name"));
        case InsuranceJnlTemplate.Count of
            1:
                InsuranceJnlTemplate.Find('-');
            else
                JnlSelected := PAGE.RunModal(0, InsuranceJnlTemplate) = ACTION::LookupOK;
        end;
        if not JnlSelected then
            Error('');

        InsuranceJnlBatch.FilterGroup(2);
        InsuranceJnlBatch.SetRange("Journal Template Name", InsuranceJnlTemplate.Name);
        InsuranceJnlBatch.FilterGroup(0);
    end;

    procedure CheckName(CurrentJnlBatchName: Code[10]; var InsuranceJnlLine: Record "Leave Journal Line")
    var
        InsuranceJnlBatch: Record "Leave Journal Batch";
    begin
        InsuranceJnlBatch.Get(InsuranceJnlLine.GetRangeMax("Journal Template Name"), CurrentJnlBatchName);
    end;

    procedure SetName(CurrentJnlBatchName: Code[10]; var InsuranceJnlLine: Record "Leave Journal Line")
    begin
        InsuranceJnlLine.FilterGroup := 2;
        InsuranceJnlLine.SetRange("Journal Batch Name", CurrentJnlBatchName);
        InsuranceJnlLine.FilterGroup := 0;
        if InsuranceJnlLine.Find('-') then;
    end;

    procedure LookupName(var CurrentJnlBatchName: Code[10]; var InsuranceJnlLine: Record "Leave Journal Line"): Boolean
    var
        InsuranceJnlBatch: Record "Insurance Journal Batch";
    begin
        Commit;

        InsuranceJnlBatch."Journal Template Name" := InsuranceJnlLine.GetRangeMax("Journal Template Name");
        InsuranceJnlBatch.Name := InsuranceJnlLine.GetRangeMax("Journal Batch Name");
        InsuranceJnlBatch.FilterGroup(2);
        InsuranceJnlBatch.SetRange("Journal Template Name", InsuranceJnlBatch."Journal Template Name");
        InsuranceJnlBatch.FilterGroup(0);
        if PAGE.RunModal(0, InsuranceJnlBatch) = ACTION::LookupOK then begin
            CurrentJnlBatchName := InsuranceJnlBatch.Name;
            SetName(CurrentJnlBatchName, InsuranceJnlLine);
        end;
    end;

    procedure CheckTemplateName(CurrentJnlTemplateName: Code[10]; var CurrentJnlBatchName: Code[10])
    var
        InsuranceJnlBatch: Record "Leave Journal Batch";
    begin
        if not InsuranceJnlBatch.Get(CurrentJnlTemplateName, CurrentJnlBatchName) then begin
            InsuranceJnlBatch.SetRange("Journal Template Name", CurrentJnlTemplateName);
            if not InsuranceJnlBatch.Find('-') then begin
                InsuranceJnlBatch.Init;
                InsuranceJnlBatch."Journal Template Name" := CurrentJnlTemplateName;
                InsuranceJnlBatch.SetupNewBatch;
                InsuranceJnlBatch.Name := Text002;
                InsuranceJnlBatch.Description := Text003;
                InsuranceJnlBatch.Insert(true);
                Commit;
            end;
            CurrentJnlBatchName := InsuranceJnlBatch.Name;
        end;
    end;

    procedure GetDescriptions(InsuranceJnlLine: Record "Leave Journal Line"; var InsuranceDescription: Text[30]; var FADescription: Text[30])
    var
        Insurance: Record "leave Application";
        FA: Record Employee;
    begin
        if InsuranceJnlLine."Document No." <> OldInsuranceNo then begin
            InsuranceDescription := '';
            if InsuranceJnlLine."Document No." <> '' then
                if Insurance.Get(InsuranceJnlLine."Document No.") then
                    InsuranceDescription := Insurance.Comments;
            OldInsuranceNo := InsuranceJnlLine."Document No.";
        end;
        if InsuranceJnlLine."Staff No." <> OldFANo then begin
            FADescription := '';
            if InsuranceJnlLine."Staff No." <> '' then
                if FA.Get(InsuranceJnlLine."Staff No.") then
                    FADescription := FA."First Name";
            OldFANo := FA."No.";
        end;
    end;

    Procedure IsEmployeeOnLeave(EmpNo: Code[20]; DateToCheck: Date): Boolean
    var
        LeaveApplication: Record "Leave Application";
    begin
        if DateToCheck = 0D then
            DateToCheck := Today;
        LeaveApplication.Reset();
        LeaveApplication.SetRange("Employee No", EmpNo);
        LeaveApplication.SetFilter(Status, '%1|%2', LeaveApplication.Status::Approved, LeaveApplication.Status::"Pending Approval");
        LeaveApplication.SetFilter("Start Date", '<=%1', DateToCheck);
        LeaveApplication.SetFilter("end Date", '>=%1', DateToCheck);
        if LeaveApplication.FindFirst() then
            exit(true);
        exit(false);
    end;
    // leaveApplication.Reset();
    //             leaveApplication.SetFilter(Status, '%1|%2', leaveApplication.Status::Approved, leaveApplication.Status::"Pending Approval");
    //             //leaveApplication.SETFILTER("Start Date",'%1..%2',Rec."Start Date",Rec."End Date");
    //             leaveApplication.SetRange("Employee No", Rec.Reliever);
    //             if leaveApplication.FindSet then begin
    //                 repeat
    //                     if ((leaveApplication."Start Date" <= Rec."Start Date") and (leaveApplication."End Date" >= Rec."End Date")) or
    //                       ((leaveApplication."End Date" >= Rec."Start Date") and (leaveApplication."End Date" <= Rec."End Date")) then
    //                         Error('%1 is on leave between %2 and %3 which is within the period you are applying for', leaveApplication."Employee Name",
    //                                 leaveApplication."Start Date", leaveApplication."End Date");
    //                 until leaveApplication.Next = 0;
    //             end;

    Procedure ValidateLeaveApplicationReliever(LeaveApplication: Record "Leave Application")
    var
    begin
        //Check Leave
        CheckRelieverIsOnLeave(LeaveApplication);
        //Check Training
    end;

    Procedure CheckRelieverIsOnLeave(LeaveApplication: Record "Leave Application")
    var
        ReleaverDaysOnLeave: Integer;
        Factory: Codeunit IanSoftFactory;
        CurrentDate: Date;
    begin
        ReleaverDaysOnLeave := 0;
        CurrentDate := LeaveApplication."Start Date";
        while CurrentDate < LeaveApplication."End Date" do begin
            if (IsEmployeeOnLeave(LeaveApplication.Reliever, CurrentDate)) and (Not Factory.IsNonWorkingDay(CurrentDate, false, false, false)) then
                ReleaverDaysOnLeave := ReleaverDaysOnLeave + 1;
            CurrentDate := CurrentDate + 1;
        end;
        if ReleaverDaysOnLeave > 0 then begin
            Error('The reliever %1 is on leave for %2 days during the period of leave application %3', LeaveApplication.Reliever, ReleaverDaysOnLeave, LeaveApplication."Application No");
        end;
    end;

    procedure CheckRelieverHasLeavePlan(LeaveApplication: Record "Leave Application"): Text
    var
        LeavePlan: Record "Leave Plan";
        LeavePlanLines: Record "Leave Plan Lines";
        RelieverName: Text[100];
        Emp: Record Employee;
    begin
        if Emp.Get(LeaveApplication.Reliever) then
            RelieverName := Emp.FullName()
        else
            exit;
        LeavePlan.Reset();
        LeavePlan.SetRange("Employee No.", LeaveApplication.Reliever);
        LeavePlan.SetRange(Status, LeavePlan.Status::Approved);
        LeavePlan.SetRange("Leave Calender Code", LeaveApplication."Leave Calender Code");
        if LeavePlan.FindFirst() then begin
            LeavePlanLines.Reset();
            LeavePlanLines.SetRange("Plan No.", LeavePlan."Plan No.");
            LeavePlanLines.SetRange("Employee Code.", LeavePlan."Employee No.");
            LeavePlanLines.SetFilter("End Date", '>%1', LeaveApplication."Start Date");
            if LeavePlanLines.FindFirst() then
                exit(StrSubstNo('Warning*Please note that %1 has a leave planned between %2 and %3 ', RelieverName, LeavePlanLines."Start Date", LeavePlanLines."End Date"));
        end;
    end;

    Procedure ValidateLeaveDoesNotOverlap(LeaveApplication: Record "Leave Application")
    var
        LeaveApplicationb: Record "Leave Application";
    begin
        LeaveApplicationb.Reset();
        LeaveApplicationb.SetRange("Employee No", LeaveApplication."Employee No");
        LeaveApplicationb.SetFilter(Status, '%1|%2', LeaveApplicationb.Status::Approved, LeaveApplicationb.Status::"Pending Approval");
        LeaveApplicationb.SetFilter("Start Date", '<=%1', LeaveApplication."Start Date");
        LeaveApplicationb.SetFilter("end Date", '>=%1', LeaveApplication."End Date");
        LeaveApplicationb.SetFilter("Application No", '<>%1', LeaveApplication."Application No");
        if LeaveApplicationb.FindFirst() then
            Error('Leave Application %1 overlaps with another leave application %2 ', LeaveApplicationb."Reference No.", LeaveApplication."Reference No.");
    end;


    //Validate that there is at least one person on duty in the department
    local Procedure ValidateDepartmentonLeaveApplication(LeaveApplication: Record "Leave Application")
    var
        Department: Record "Dimension Value";
        DepartmentCount: Integer;
        EmployeesOnLeave: Integer;
        Emp: Record Employee;
        Empb: Record Employee;
        DepartmentName: Text[100];
    begin
        Department.Reset();
        Department.SetRange("Code", LeaveApplication."Global Dimension 2 Code");
        Department.SetRange("Global Dimension No.", 2);
        if Department.FindFirst() then
            DepartmentName := Department.Name;
        DepartmentCount := 0;
        EmployeesOnLeave := 0;
        Emp.Reset();
        Emp.SetRange("Global Dimension 2 Code", LeaveApplication."Global Dimension 2 Code");
        if Emp.FindSet() then begin
            DepartmentCount := Emp.Count();
            repeat
                if CheckEmpIsOnLeave(Emp."No.", LeaveApplication."Start Date", LeaveApplication."End Date") then
                    EmployeesOnLeave := EmployeesOnLeave + 1;
            until Emp.Next() = 0;
        end;
        if (EmployeesOnLeave + 1) >= DepartmentCount then begin
            Error('There is no one on duty in the department %1 during the period of leave application %2', LeaveApplication."Global Dimension 2 Code", LeaveApplication."Application No");
        end;

    end;

    Procedure CheckEmpIsOnLeave(EmpNo: Code[20]; StartDate: Date; EndDate: Date): Boolean
    var
        ReleaverDaysOnLeave: Integer;
        Factory: Codeunit IanSoftFactory;
        CurrentDate: Date;
    begin
        ReleaverDaysOnLeave := 0;
        CurrentDate := StartDate;
        while CurrentDate < EndDate do begin
            if (IsEmployeeOnLeave(EmpNo, CurrentDate)) and (Factory.IsNonWorkingDay(CurrentDate, false, false, false)) then
                ReleaverDaysOnLeave := ReleaverDaysOnLeave + 1;
            CurrentDate := CurrentDate + 1;
        end;
        if ReleaverDaysOnLeave > 0 then
            exit(true);
        exit(false);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", OnSendLeaveAppForApproval, '', false, false)]
    Procedure OnbeforesendLeaveAppForApproval(var LeaveApp: Record "Leave Application")
    begin
        ValidateDepartmentonLeaveApplication(LeaveApp);
    end;


    Procedure GetLeaveEntryType(LeaveAction: Enum "Leave Action")LeaveEntryType: Enum "Leave Entry Type"
    begin
        case LeaveAction of
            Leaveaction::Entitlement,
            Leaveaction::"Opening Balance",
            Leaveaction::Reimbursement,
            Leaveaction::Recall,
            LeaveAction::Assignment:
                LeaveEntryType := LeaveEntryType::Positive;
            LeaveAction::"Negative Adjustment",
            LeaveAction::Application:
                LeaveEntryType := LeaveEntryType::Negative;
            LeaveAction::Accrual:
                LeaveEntryType := LeaveEntryType::Earned;
        end;
    end;

    Procedure GetSickLeave():Code[40]
    var
        LeaveType: Record "Leave Types";
    begin   
        LeaveType.Reset();
        LeaveType.SetRange("Is Sick Leave",true);
        if LeaveType.FindFirst() then
            exit(LeaveType.Code);
        Error('Sick Leave Type not found'); 
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling Ext", OnbeforesendLeaveAppForApproval, '', false, false)]
    Procedure CheckIsReleivingSomeoneOnLeave(LeaveApp: Record "Leave Application")
    var
        LeaveApplicationb: Record "Leave Application";
        LeaveType: Record "Leave Types";
        Emp: Record Employee;
    begin
        LeaveApplicationb.Reset();
        LeaveApplicationb.SetRange(Reliever, LeaveApp."Employee No");
        LeaveApplicationb.SetFilter(Status, '%1|%2', LeaveApplicationb.Status::Approved, LeaveApplicationb.Status::"Pending Approval");
        LeaveApplicationb.SetFilter("Start Date", '<=%1', LeaveApp."Start Date");
        LeaveApplicationb.SetFilter("end Date", '>=%1', LeaveApp."End Date");
        if LeaveApplicationb.FindFirst() then begin
            if Emp.Get(LeaveApp."Employee No") then begin
                Error('You have relieved %1 between %2 and %3 for %4 ', Emp.FullName(), LeaveApplicationb."Start Date", LeaveApplicationb."End Date", LeaveApplicationb."Leave Code");
            end;
        end;
    end;

    procedure GetNextLeaveApplicationNo(ApplicationNo: Code[20]; Calendar: Code[30]; EmpNo: Code[20]) ReferenceNo: Text
    var
        LeaveApplication: Record "Leave Application";
        LeaveCount: Integer;
    begin
        LeaveApplication.Reset();
        LeaveApplication.SetRange("Employee No", EmpNo);
        LeaveApplication.SetFilter("Application No", '<>%1', ApplicationNo);
        LeaveApplication.SetFilter("Leave Calender Code", Calendar);
        if LeaveApplication.FindSet() then begin
            LeaveCount := LeaveApplication.Count();
        end;
        ReferenceNo := Calendar  + '-' + EmpNo + '-' + Format(LeaveCount + 1);

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", IanOnAfterReleaseLeaveRecall, '', false, false)]

    local procedure IanOnAfterReleaseLeaveRecall(var LeaveRecall: Record "leave Recall")
    begin
        NotifyEmployeeOnLeaveRecall(LeaveRecall);
        NotifyRelieverOnLeaveRecall(LeaveRecall);
    end;

    procedure NotifyEmployeeOnLeaveRecall(LeaveRecall: Record "leave Recall")
    var
        RecRef: RecordRef;
        CCRecipients: List of [Text];
        BCCRecipients: List of [Text];
        ToRecipients: List of [Text];
        UserSetup: Record "User Setup";
        fref: FieldRef;
        Emp: Record Employee;
        Mail: Codeunit "Email Message";
        Email: Codeunit Email;
        Body: Text;
        Factory: Codeunit IanSoftFactory;
        Subject: Text;
        LeaveApplication: Record "Leave Application";
        LeaveType: Record "Leave Types";
        Supervisor: Record Employee;
        HR: Record Employee;
        HumanResSetup: Record "Human Resources Setup";
    begin
        Clear(CCRecipients);
        Clear(BCCRecipients);
        Clear(ToRecipients);
        LeaveApplication.Get(LeaveRecall."Leave No.To Recall");
        LeaveType.Get(LeaveApplication."Leave Code");
        Emp.Get(LeaveApplication."Employee No");
        Subject := 'Leave Recall Notification';
        Body := 'Dear ' + Emp.FullName() + ',<br>' +
                'Your leave application for <b>' + LeaveType.Description + '</b> has been recalled by '+LeaveRecall."Supervisor Name" +'.<br><br>';
        Body += '<b> Leave Details:</b><br>';
        Body := Body + 'Leave  No: ' + LeaveApplication."Reference No." + '<br>' +
                'Leave Type: ' + LeaveType.Description + '<br>' +
                'Leave Start Date: ' + Format(LeaveApplication."Start Date") + '<br>' +
                'Leave Days: ' + Format(LeaveApplication."Days Applied") + '<br>' +
                'Leave End Date: ' + Format(LeaveApplication."End Date") + '<br>' +
                'Reliever: ' + Format(LeaveApplication."Reliever Name") + '(' + LeaveApplication.Reliever + ')' + '<br><br>'+
                'Return to work date: ' + Format(LeaveRecall."Recall From") + '<br><br>' +
                'Days Recalled: ' + Format(LeaveRecall."Days To Recall") + '<br>' +
                'Recalled To: ' + format(LeaveRecall."Recall To") + '<br><br>' +
        Factory.GetHRMailFooter(true);
        ToRecipients.Add(Emp."Company E-Mail");
        CCRecipients.Add(Supervisor."Company E-Mail");
        HumanResSetup.Get();
        IF hr.Get(HumanResSetup."Leave HRO") THEN BEGIN
            CCRecipients.Add(HR."Company E-Mail");
        END;
        Mail.Create(ToRecipients,Subject,Body,true,CCRecipients,BCCRecipients);
        Email.Send(Mail);
    end;

    procedure NotifyRelieverOnLeaveRecall(LeaveRecall: Record "leave Recall")
    var
        RecRef: RecordRef;
        CCRecipients: List of [Text];
        BCCRecipients: List of [Text];
        ToRecipients: List of [Text];
        UserSetup: Record "User Setup";
        fref: FieldRef;
        Emp: Record Employee;
        Emp2: Record Employee;
        Mail: Codeunit "Email Message";
        Email: Codeunit Email;
        Body: Text;
        Factory: Codeunit IanSoftFactory;
        Subject: Text;
        LeaveApplication: Record "Leave Application";
        LeaveType: Record "Leave Types";
        Supervisor: Record Employee;
        HR: Record Employee;
        HumanResSetup: Record "Human Resources Setup";
    begin
        Clear(CCRecipients);
        Clear(BCCRecipients);
        Clear(ToRecipients);
        LeaveApplication.Get(LeaveRecall."Leave No.To Recall");
        LeaveType.Get(LeaveApplication."Leave Code");
        Emp.Get(LeaveApplication."Reliever");
        Emp2.Get(LeaveApplication."Employee No");
        Subject := 'Leave Recall Notification';
        Body := 'Dear ' + Emp.FullName() + ',<br>' +
                'leave application  ' + LeaveType.Description + 'for '+ Emp2.FullName() +  ' has been recalled by '+ LeaveRecall."Supervisor Name"+'.<br>';
        Body += '<b> Leave Details:</b><br>';
        Body := Body + 'Leave Application No: ' + LeaveApplication."Application No" + '<br>' +
                'Leave Type: ' + LeaveType.Description + '<br>' +
                'Leave Start Date: ' + Format(LeaveApplication."Start Date") + '<br>' +
                'Leave Days: ' + Format(LeaveApplication."Days Applied") + '<br>' +
                'Leave End Date: ' + Format(LeaveApplication."End Date") + '<br>' +
                'Reliever: ' + Format(LeaveApplication."Reliever Name") + '(' + LeaveApplication.Reliever + ')' + '<br><br>'+
                'Return to work date: ' + Format(LeaveRecall."Recall From") + '<br>' +
                'Days Recalled: ' + Format(LeaveRecall."Days To Recall") + '<br>' +
                'Recalled To: ' + format(LeaveRecall."Recall To") + '<br><br>'+
        Factory.GetHRMailFooter(true);
        ToRecipients.Add(Emp."Company E-Mail");
        // CCRecipients.Add(Supervisor."Company E-Mail");
        // HumanResSetup.Get();
        // IF hr.Get(HumanResSetup."Leave HRO") THEN BEGIN
        //     CCRecipients.Add(HR."Company E-Mail");
        // END;
        Mail.Create(ToRecipients,Subject,Body,true,CCRecipients,BCCRecipients);
        Email.Send(Mail);
    end;

    Procedure ApplyLeaveFromLeavePlan(LeavePlanLine: Record "Leave Plan Lines"): Text
    var
        LeaveApplication: Record "Leave Application";
        LeaveApplicationb: Record "Leave Application";
        LeavePlan: Record "Leave Plan";
        LeavePlanLines2: Record "Leave Plan Lines";
        LeaveType: Record "Leave Types";
        Employee: Record Employee;
        LeavePlanSubform: Page "Leave Plan Subform";
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        if LeavePlanLine.Applied then
            if LeaveApplication.Get(LeavePlanLine."Leave Application No") then
                Error('Leave Plan  has already been applied for with leave', LeaveApplication."Reference No.");
        LeaveApplicationb.Init();
        LeaveApplicationb.Validate("Leave Calender Code", LeavePlanLine."Leave Calender");
        LeaveApplicationb.Validate("Employee No", LeavePlanLine."Employee Code.");
        LeaveApplicationb.Validate("Leave Code", LeavePlanLine."Leave Code");
        LeaveApplicationb.Validate("Start Date", LeavePlanLine."Start Date");
        LeaveApplicationb.Validate("Days Applied", LeavePlanLine."Days Planned");
        if LeaveApplicationb.Insert(true) then begin
            LeavePlanLine.Applied := true;
            LeavePlanLine."Leave Application No" := LeaveApplicationb."Application No";
            LeavePlanLine.Modify(true);
            if GuiAllowed then begin
                if ConfirmManagement.GetResponseOrDefault(StrSubstNo('Leave Application %1 has been created. Do you want to open it?', LeaveApplicationb."Reference No."), false) then begin
                    Page.Run(page::"Leave Application Header", LeaveApplicationb);
                end;
            end
            else
                exit(StrSubstNo('Leave Application %1 has been created', LeaveApplicationb."Reference No."));

        end
        else
            Error('Leave Application %1 could not be created', LeaveApplicationb."Reference No.");
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling Ext", OnbeforeSendLeavePlanForApproval, '', false,false)]
   
     local procedure OnbeforeSendLeavePlanForApproval(var LeavePlan: Record "Leave Plan")
     var
     LeavePlanLine: Record "Leave Plan Lines";
    begin
        LeavePlanLine.Reset();
        LeavePlanLine.SetRange("Plan No.", LeavePlan."Plan No.");
        if  LeavePlanLine.FindSet() then begin
            repeat
                if LeavePlanLine."Start Date" <> 0D then
                if LeavePlanLine."End Date" = 0D then
                    Error('End Date cannot be blank for Leave Plan Line %1 starting %2', LeavePlanLine."Line No",LeavePlanLine."Start Date");
            until LeavePlanLine.Next() = 0;
        end
        else
            Error('No Leave Plan Lines found for Leave Plan %1', LeavePlan."Plan No.");
    end;
}

