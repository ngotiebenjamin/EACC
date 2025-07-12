codeunit 52203496 "Organisation Management"
{
    trigger OnRun()
    begin
        GetAllEmployeesSupervisedByEmp('E0260');
    end;

    procedure GetEmployeeDesignation(EmployeeID: Code[20]): Text
    var
        Emp: Record Employee;
    begin
        If Emp.Get(EmployeeID) then begin
            exit(GenerateDesignation(Emp."Job Title", Emp."Global Dimension 1 Code", Emp."Global Dimension 1 Code", Emp."Global Dimension 3 Code"));
        end else begin
            exit('');
        end;
    end;

    Procedure GenerateDesignation(JobPosition: Code[20]; GlobalDimension1Code: Code[20]; GlobalDimension2Code: Code[20]; GlobalDimension3Code: Code[20]): Text
    var
        DimensionValue: Record "Dimension Value";
        GeneralLedgerSetup: Record "General Ledger Setup";
        HRJobs: Record "HR Jobs";
    begin
        if JobPosition = '' then
            exit('');
        HRJobs.Get(JobPosition);
        GeneralLedgerSetup.Get();
        if GlobalDimension3Code <> '' then begin
            DimensionValue.Get(GeneralLedgerSetup."Shortcut Dimension 3 Code", GlobalDimension3Code);
            exit(HRJobs."Job Description" + ' - ' + DimensionValue.Name);
        end;
        if GlobalDimension2Code <> '' then begin
            DimensionValue.Get(GeneralLedgerSetup."Shortcut Dimension 2 Code", GlobalDimension2Code);
            exit(HRJobs."Job Description" + ' - ' + DimensionValue.Name);
        end;
        if GlobalDimension1Code <> '' then begin
            DimensionValue.Get(GeneralLedgerSetup."Shortcut Dimension 1 Code", GlobalDimension1Code);
            exit(HRJobs."Job Description" + ' - ' + DimensionValue.Name);
        end;
        exit(HRJobs."Job Description");
    end;


    Procedure GetEmployeeSupervisors(EmployeeID: Code[20]): array[3] of Code[50]
    var
        Emp: Record Employee;
        UserSetup: Record "User Setup";
        JobPosition: Record "HR Jobs";
        Supervisor: array[3] of Code[50];
        Supervisor1: array[3] of Code[50];
        GeneralLedgerSetup: Record "General Ledger Setup";
        i: Integer;
        Reliever: Code[50];
        ManagerNo: Code[20];
        Supervisor2: Code[20];
    begin
        Emp.Get(EmployeeID);
        Clear(Supervisor);
        Clear(Supervisor1);

        for i := 1 to 3 do begin
            Supervisor[i] := GetSupervisors(Emp."No.", Emp."Global Dimension 1 Code", Emp."Global Dimension 2 Code", Emp."Global Dimension 3 Code") [i];
            
            if Supervisor[i] <> '' then begin
                if CheckIfUserIsOnLeave(Supervisor[i], WorkDate, Reliever) then begin
                    Supervisor1[i] := Reliever;
                end else begin
                    Supervisor1[i] := Supervisor[i];
                end;
            end;
            if Supervisor[1] <> '' then begin
                ManagerNo := GetEmployeeNoFromUserID(Supervisor1[1]);
            end;
            if Supervisor[2] <> '' then begin
                Supervisor2 := GetEmployeeNoFromUserID(Supervisor1[2]);
            end;
        end;
        if Emp."Manager No." <> ManagerNo then begin
            Emp.Validate("Manager No.", ManagerNo);
        end;
        if Emp."Supervisor Two" <> Supervisor2 then begin
            Emp.Validate("Supervisor Two", Supervisor2);
        end;
        Emp.Modify();
        exit(Supervisor1);
    end;
       Procedure GetEmployeeSupervisorsAppraisal(EmployeeID: Code[20]): array[3] of Code[50]
    var
        Emp: Record Employee;
        UserSetup: Record "User Setup";
        JobPosition: Record "HR Jobs";
        Supervisor: array[3] of Code[50];
        Supervisor1: array[3] of Code[50];
        GeneralLedgerSetup: Record "General Ledger Setup";
        i: Integer;
        Reliever: Code[50];
    begin
        Emp.Get(EmployeeID);
        Clear(Supervisor);
        Clear(Supervisor1);

        for i := 1 to 3 do begin
            Supervisor[i] := GetSupervisors(Emp."No.", Emp."Global Dimension 1 Code", Emp."Global Dimension 2 Code", Emp."Global Dimension 3 Code") [i];
            if Supervisor[i] <> '' then begin
                    Supervisor1[i] := Supervisor[i];
            end;

        end;
        exit(Supervisor1);
    end;

    Procedure GetSupervisors(EmpNo: Code[20]; GlobalDimension1Code: Code[20]; GlobalDimension2Code: Code[20]; GlobalDimension3Code: Code[20]): array[3] of Code[50]
    var
        DimensionValue: Record "Dimension Value";
        DimensionValueb: Record "Dimension Value";
        GeneralLedgerSetup: Record "General Ledger Setup";
        Supervisors: array[3] of Code[50];
        HRJobs: Record "HR Jobs";
    begin
        Clear(Supervisors);
        GeneralLedgerSetup.Get();
        if GlobalDimension3Code <> '' then begin
            DimensionValue.Get(GeneralLedgerSetup."Shortcut Dimension 3 Code", GlobalDimension3Code);
            Supervisors[1] := GetDimensionHead(GeneralLedgerSetup."Shortcut Dimension 3 Code", DimensionValue.Code);
            Supervisors[2]:= GetDimensionHead(GeneralLedgerSetup."Shortcut Dimension 2 Code",DimensionValue."Dimension 2 Link Code");
            if Supervisors[1] = GetUserId(EmpNo) then begin
                Supervisors[1] := GetDimensionHead(GeneralLedgerSetup."Shortcut Dimension 2 Code", DimensionValue."Dimension 2 Link Code");
                DimensionValueb.Get(GeneralLedgerSetup."Shortcut Dimension 2 Code", DimensionValue."Dimension 2 Link Code");
                Supervisors[2]:= GetDimensionHead(GeneralLedgerSetup."Shortcut Dimension 1 Code", DimensionValueb."Dimension 1 Link Code");
            end;
            exit(Supervisors);
        end;
        if (GlobalDimension2Code <> '') AND (GlobalDimension1Code <> '') then begin
            DimensionValue.Get(GeneralLedgerSetup."Shortcut Dimension 2 Code", GlobalDimension2Code);
            Supervisors[1] := GetDimensionHead(GeneralLedgerSetup."Shortcut Dimension 2 Code", DimensionValue.Code);
            Supervisors[2]:= GetDimensionHead(GeneralLedgerSetup."Shortcut Dimension 1 Code", DimensionValue."Dimension 1 Link Code");
            if Supervisors[1] = GetUserId(EmpNo) then begin
                Supervisors[1] := GetDimensionHead(GeneralLedgerSetup."Shortcut Dimension 1 Code", DimensionValue."Dimension 1 Link Code");
                Supervisors[2] := GetExecutiveHead();
            end;
            exit(Supervisors);
        end;
        if (GlobalDimension2Code <> '') AND (GlobalDimension1Code = '') then begin
            DimensionValue.Get(GeneralLedgerSetup."Shortcut Dimension 2 Code", GlobalDimension2Code);
            Supervisors[1] := GetDimensionHead(GeneralLedgerSetup."Shortcut Dimension 1 Code", DimensionValue.Code);
            Supervisors[2]:= GetExecutiveHead();
            if Supervisors[1] = GetUserId(EmpNo) then begin
                Supervisors[1] := GetExecutiveHead();
                Supervisors[2]:= '';
            end;
            exit(Supervisors);
        end;
        if GlobalDimension1Code <> '' then begin
            DimensionValue.Get(GeneralLedgerSetup."Shortcut Dimension 1 Code", GlobalDimension1Code);
            Supervisors[1] := GetDimensionHead(GeneralLedgerSetup."Shortcut Dimension 1 Code", DimensionValue.Code);
            Supervisors[2] := GetExecutiveHead();
            if Supervisors[1] = GetUserId(EmpNo) then begin
                Supervisors[1] := GetExecutiveHead();
                Supervisors[2] := '';
               // Supervisors[2] := GetBoardChair();
            end;
            exit(Supervisors);
        end;
        if GlobalDimension1Code = '' then begin
            Supervisors[1] := GetExecutiveHead();
            Supervisors[2]:= '';
            if Supervisors[1] = GetUserId(EmpNo) then begin
                Supervisors[1] := GetBoardChair();
                Supervisors[2]:= '';
            end;
        end;
        exit(Supervisors);
    end;

    Procedure GetUserId(EmpNo: Code[20]):Code[50]
    var
    UserSetup: Record "User Setup";
    begin
        UserSetup.Reset();
        UserSetup.SetRange("Employee No.",EmpNo);
        if UserSetup.FindFirst() then
        exit(UserSetup."User ID");
    end;
    local Procedure GetBoardChair(): Code[50]
    var
        HumanResourcesSetup: Record "Human Resources Setup";
        Emp: Record Employee;
        UserSetup: Record "User Setup";
    begin
        HumanResourcesSetup.Get();
        Emp.Reset();
        Emp.SetRange(Status, Emp.Status::Active);
        Emp.SetRange("Job Title", HumanResourcesSetup."Board Position");
        if Emp.FindFirst() then begin
            UserSetup.Reset();
            UserSetup.SetRange("Employee No.", Emp."No.");
            if UserSetup.FindFirst() then begin
                exit(UserSetup."User ID");
            end;
        end;
        exit('');
    end;

    local Procedure GetExecutiveHead(): Code[50]
    var
        HumanResourcesSetup: Record "Human Resources Setup";
        Emp: Record Employee;
        UserSetup: Record "User Setup";
    begin
        HumanResourcesSetup.Get();
        Emp.Reset();
        Emp.SetRange(Status, Emp.Status::Active);
        Emp.SetRange("Job Title", HumanResourcesSetup."Executive Position");
        if Emp.FindFirst() then begin
            UserSetup.Reset();
            UserSetup.SetRange("Employee No.", Emp."No.");
            if UserSetup.FindFirst() then begin
                exit(UserSetup."User ID");
            end;
        end;
        exit('');
    end;

    Procedure GetExecutiveHeadEmpNo(): Code[20]
    var
        HumanResourcesSetup: Record "Human Resources Setup";
        Emp: Record Employee;
    begin
        HumanResourcesSetup.Get();
        Emp.Reset();
        Emp.SetRange(Status, Emp.Status::Active);
        Emp.SetRange("Job Title", HumanResourcesSetup."Executive Position");
        if Emp.FindFirst() then begin
                exit(Emp."No.");
            
        end;
        Error('An employee with the title %1 does not exist', HumanResourcesSetup."Executive Position");
        exit('');
    end;

    local Procedure GetNextLevelSupervisor(DimensionCode: Code[20]; DimensionValue: Code[20]): Code[50]
    var
        DimensionValueRec: Record "Dimension Value";
        DimensionHead: Text;
        UserSetup: Record "User Setup";
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        DimensionHead := '';
        if DimensionValueRec.Get(DimensionCode, DimensionValue) then begin
            UserSetup.Reset();
            UserSetup.SetRange("Employee No.", DimensionValueRec."Headed By");
            if UserSetup.FindFirst() then begin
                DimensionHead := UserSetup."User ID";
            end;
        end;
        exit(DimensionHead);
    end;

    Procedure GetDimensionHead(DimensionCode: Code[20]; DimensionValue: Code[20]): Code[50]
    var
        DimensionValueRec: Record "Dimension Value";
        DimensionHead: Text;
        UserSetup: Record "User Setup";
    begin
        DimensionHead := '';
        if DimensionValueRec.Get(DimensionCode, DimensionValue) then begin
            UserSetup.Reset();
            UserSetup.SetRange("Employee No.", DimensionValueRec."Headed By");
            if UserSetup.FindFirst() then begin
                DimensionHead := UserSetup."User ID";
            end;
        end;
        exit(DimensionHead);
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnCreateApprovalRequestsOnElseCase', '', false, false)]
    local procedure OnCreateApprovalRequestsOnElseCase(WorkflowStepArgument: Record "Workflow Step Argument"; var ApprovalEntryArgument: Record "Approval Entry")
    var
        Approvers: array[3] of Code[50];
        Approver: Code[50];
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        Sequence: Integer;
        EmpNo: Code[20];
        i: Integer;
    begin
        case WorkflowStepArgument."Approver Type" of
            WorkflowStepArgument."Approver Type"::Hierachy:
                begin
                    Sequence := 0;
                    Clear(Approvers);
                    EmpNo := '';
                    EmpNo := GetEmployeeNoFromRecordID(ApprovalEntryArgument."Record ID to Approve");
                    for i := 1 to ArrayLen(GetEmployeeSupervisors(EmpNo)) do begin
                        Approvers[i] := GetEmployeeSupervisors(EmpNo)[i];
                        if Approvers[i] <> '' then
                        ApprovalsMgmt.MakeApprovalEntry(ApprovalEntryArgument, i, Approvers[i], WorkflowStepArgument);
                       // i := i + 1;
                    end;
                end;
            WorkflowStepArgument."Approver Type"::Leave:
                begin
                    CreateLeaveApprovalRequests(WorkflowStepArgument, ApprovalEntryArgument);
                end;
            WorkflowStepArgument."Approver Type"::Training:
            begin
                CreateTrainingApprovalRequests(WorkflowStepArgument, ApprovalEntryArgument);
            end;
        end;
    end;
    local procedure CreateTrainingApprovalRequests(WorkflowStepArgument: Record "Workflow Step Argument"; ApprovalEntryArgument: Record "Approval Entry")
    var
        TrainingApplication: Record "Training Application";
        TrainingNeed: Record "Training Need";
        GroupTraining: Record "Group Training Header";
        IanSoftFactory: Codeunit IanSoftFactory;
        Employee: Record Employee;
        ApprovalsMgt: Codeunit "Approvals Mgmt.";
        CompanyInfo: Record "Company Information";
        RecRef: RecordRef;
        Factory: Codeunit IanSoftFactory;
        Supervisor: array[3] of Code[50];
        i : Integer;
        begin
        RecRef := ApprovalEntryArgument."Record ID to Approve".GetRecord();
        Case RecRef.Number of
            Database::"Training Application":
                begin
                    RecRef.SetTable(TrainingApplication);
                    TrainingApplication.Reset();
                    TrainingApplication.SetRange("Application No", ApprovalEntryArgument."Document No.");
                    TrainingApplication.FindFirst();
                    TrainingApplication.TestField("Application No");
                    Clear(Supervisor);
                    //for i := 1 to ArrayLen(GetEmployeeSupervisors(Emp."No.")) do begin
                    for i := 1 to 3 do begin
                        Supervisor[i] := GetEmployeeSupervisors(TrainingApplication."Employee No") [i];
                    end;
                    ApprovalsMgt.MakeApprovalEntry(ApprovalEntryArgument, 1, Supervisor[1], WorkflowStepArgument);
                    ApprovalsMgt.MakeApprovalEntry(ApprovalEntryArgument, 2, GetTrainingHRO, WorkflowStepArgument);
                end;
            Database::"Training Need":
                begin
                    RecRef.SetTable(TrainingNeed);
                    TrainingNeed.Reset();
                    TrainingNeed.SetRange("Document No", ApprovalEntryArgument."Document No.");
                    TrainingNeed.FindFirst();
                    TrainingNeed.TestField("Document No");
                    Clear(Supervisor);
                    //for i := 1 to ArrayLen(GetEmployeeSupervisors(Emp."No.")) do begin
                    for i := 1 to 3 do begin
                        Supervisor[i] := GetEmployeeSupervisors(TrainingNeed."Employee No") [i];
                    end;
                    ApprovalsMgt.MakeApprovalEntry(ApprovalEntryArgument, 1, Supervisor[1], WorkflowStepArgument);
                  ApprovalsMgt.MakeApprovalEntry(ApprovalEntryArgument, 2, GetTrainingHRO, WorkflowStepArgument);
                end;
            Database::"Group Training Header":
                begin
                    RecRef.SetTable(GroupTraining);
                    GroupTraining.Reset();
                    GroupTraining.SetRange("Group Training No", ApprovalEntryArgument."Document No.");
                    GroupTraining.FindFirst();
                    GroupTraining.TestField("Group Training No");
                    Clear(Supervisor);
                    //for i := 1 to ArrayLen(GetEmployeeSupervisors(Emp."No.")) do begin
                    for i := 1 to 3 do begin
                           Supervisor[i] := GetEmployeeSupervisors(GroupTraining."Employee No") [i];
                     end;
                    ApprovalsMgt.MakeApprovalEntry(ApprovalEntryArgument, 1, Supervisor[1], WorkflowStepArgument);
                    ApprovalsMgt.MakeApprovalEntry(ApprovalEntryArgument, 2, GetTrainingHRO, WorkflowStepArgument);
                end;
       end;
    end;

    local procedure GetTrainingHRO(): Code[50]
    var
        HumanResourcesSetup: Record "Human Resources Setup";
        Factory: Codeunit IanSoftFactory;
    begin
        HumanResourcesSetup.Get();
        if HumanResourcesSetup."Training HRO" <> '' then begin
            exit(Factory.GetUserId(HumanResourcesSetup."Training HRO"));
        end
        else
        Error('Training HRO is not set in Human Resources Setup');
        exit('');
    end;

     Local Procedure CreateLeaveApprovalRequests(WorkflowStepArgument: Record "Workflow Step Argument"; ApprovalEntryArgument: Record "Approval Entry")
    var
        LeaveApplication: Record "Leave Application";
        IanSoftFactory: Codeunit IanSoftFactory;
        Employee: Record Employee;
        ApprovalsMgt: Codeunit "Approvals Mgmt.";
        CompanyInfo: Record "Company Information";
        RecRef: RecordRef;
        Factory: Codeunit IanSoftFactory;
        Supervisor: array[3] of Code[50];
        i : Integer;
        HRO: Code[50];
        HumanResourcesSetup: Record "Human Resources Setup";
        LeavePlan: Record "Leave Plan";
        LeaveRecall: Record "Leave Recall";
    begin
        RecRef := ApprovalEntryArgument."Record ID to Approve".GetRecord();
        Case RecRef.Number of
            Database::"Leave Application":
                begin
                    RecRef.SetTable(LeaveApplication);
                    LeaveApplication.Reset();
        LeaveApplication.SetRange("Application No", ApprovalEntryArgument."Document No.");
        LeaveApplication.FindFirst();
        LeaveApplication.TestField("Application No");
        LeaveApplication.TestField(Reliever);
          Clear(Supervisor);
                //for i := 1 to ArrayLen(GetEmployeeSupervisors(Emp."No.")) do begin
                for i := 1 to 3 do begin
                    Supervisor[i] := GetEmployeeSupervisors(LeaveApplication."Employee No") [i];
                end;
        ApprovalsMgt.MakeApprovalEntry(ApprovalEntryArgument, 1, Factory.GetUserId(LeaveApplication.Reliever), WorkflowStepArgument);
        if Supervisor[1] <> '' then begin
            ApprovalsMgt.MakeApprovalEntry(ApprovalEntryArgument, 2, Supervisor[1], WorkflowStepArgument);
        end;
        HumanResourcesSetup.Get();
        if HumanResourcesSetup."Leave HRO" <> '' then begin
            ApprovalsMgt.MakeApprovalEntry(ApprovalEntryArgument, 3, Factory.GetUserId(HumanResourcesSetup."Leave HRO"), WorkflowStepArgument);
        end;
                end;
            Database::"Leave Recall":
                begin
                    RecRef.SetTable(LeaveRecall);
                    LeaveRecall.Reset();
                    LeaveRecall.SetRange("Recall No", ApprovalEntryArgument."Document No.");
                    LeaveRecall.FindFirst();
                    LeaveRecall.TestField("Recall No");
                    Clear(Supervisor);
                    //for i := 1 to ArrayLen(GetEmployeeSupervisors(Emp."No.")) do begin
                    for i := 1 to 3 do begin
                        Supervisor[i] := GetEmployeeSupervisors(LeaveRecall."Supervisor Code") [i];
                    end;
                    if Supervisor[1] <> '' then begin
                        ApprovalsMgt.MakeApprovalEntry(ApprovalEntryArgument, 1, Supervisor[1], WorkflowStepArgument);
                    end;
                    // HumanResourcesSetup.Get();
                    // if HumanResourcesSetup."Leave HRO" <> '' then begin
                    //     ApprovalsMgt.MakeApprovalEntry(ApprovalEntryArgument, 2, Factory.GetUserId(HumanResourcesSetup."Leave HRO"), WorkflowStepArgument);
                    // end;
                end;
            Database::"Leave Plan":
                begin
                    RecRef.SetTable(LeavePlan);
                    LeavePlan.Reset();
                    LeavePlan.SetRange("Plan No.", ApprovalEntryArgument."Document No.");
                    LeavePlan.FindFirst();
                    LeavePlan.TestField("Plan No.");
                    LeavePlan.TestField("Employee No.");
                    Clear(Supervisor);
                    //for i := 1 to ArrayLen(GetEmployeeSupervisors(Emp."No.")) do begin
                    for i := 1 to 3 do begin
                        Supervisor[i] := GetEmployeeSupervisors(LeavePlan."Employee No.") [i];
                    end;
                    if Supervisor[1] <> '' then begin
                        ApprovalsMgt.MakeApprovalEntry(ApprovalEntryArgument, 1, Supervisor[1], WorkflowStepArgument);
                    end;
                    // HumanResourcesSetup.Get();
                    // if HumanResourcesSetup."Leave HRO" <> '' then begin
                    //     ApprovalsMgt.MakeApprovalEntry(ApprovalEntryArgument, 2, Factory.GetUserId(HumanResourcesSetup."Leave HRO"), WorkflowStepArgument);
                    // end;

                end;
            else begin
                exit;
            end;
        end;
        // Recref.SetTable(LeaveApplication);


    end;

    local Procedure GetEmployeeNoFromRecordID(RecordID: RecordID): Code[20]
    var
        Employee: Record Employee;
        UserSetup: Record "User Setup";
        RecRef: RecordRef;
        OvertimeApp: Record "Employee Overtime Application";
        ReqHeader: Record "Request Header";
        Emp: Record Employee;
        LeaveApp: Record "leave Application";
        LeaveRecall: Record "Leave Recall";
        JobRequisition: Record "Job Requisition";
        TrainingApp: Record "Training Application";
        TrainingNeed: Record "Training Need";
        LeavePlan: Record "Leave Plan";
        EmployeeExit: Record "Employee Exit";
    begin
        RecRef.Get(RecordID);
        case RecRef.Number of
            Database::"Employee Overtime Application":
                begin
                    RecRef.SetTable(OvertimeApp);
                    exit(OvertimeApp."Employee No");
                end;
            Database::"Request Header":
                begin
                    RecRef.SetTable(ReqHeader);
                    exit(ReqHeader."Employee No.");
                end;
            Database::"Leave Application":
                begin
                    RecRef.SetTable(LeaveApp);
                    exit(LeaveApp."Employee No");
                end;
            Database::"Leave Recall":
                begin
                    RecRef.SetTable(LeaveRecall);
                    exit(LeaveRecall."Employee No");
                end;
            Database::"Job Requisition":
                begin
                    RecRef.SetTable(JobRequisition);
                    exit(JobRequisition."Employee No");
                end;
            Database::"Training Application":
                begin
                    RecRef.SetTable(TrainingApp);
                    exit(TrainingApp."Employee No");
                end;
            Database::"Training Need":
                begin
                    RecRef.SetTable(TrainingNeed);
                    exit(TrainingNeed."Employee No");
                end;
            Database::"Leave Plan":
                begin
                    RecRef.SetTable(LeavePlan);
                    exit(LeavePlan."Employee No.");
                end;
            Database::"Employee Exit":
                begin
                    RecRef.SetTable(EmployeeExit);
                    exit(EmployeeExit."Employee No");
                end;
            Database::Employee:
                begin
                    RecRef.SetTable(Employee);
                    exit(Employee."No.");
                end;
            else begin
                UserSetup.Get(UserID);
                exit(UserSetup."Employee No.");
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnAfterGetDescription', '', false, false)]
    local procedure OnAfterGetDescription(WorkflowStepArgument: Record "Workflow Step Argument"; WorkflowResponse: Record "Workflow Response"; var Result: Text[250])
    var
        Workflowresponsehandling: Codeunit "Workflow Response Handling";
        ApproverLimitDesc: Text;
        ApproverTypeTok: Label '<Approver Type>';
        CreateApprovalRequestsTxt: Label 'Create an approval request for the record using approver type %1';
    begin
        case WorkflowResponse."Function Name" of
            Workflowresponsehandling.CreateApprovalRequestsCode():
                begin
                    if WorkflowStepArgument."Approver Type" = WorkflowStepArgument."Approver Type"::Hierachy then
                        Result := (CopyStr(StrSubstNo(CreateApprovalRequestsTxt, Format(WorkflowStepArgument."Approver Type")), 1, 250));
                end;
        end;
    end;

    local procedure GetTokenValue(TokenValue: Text; FieldValue: Text): Text
    begin
        if FieldValue <> '' then
            exit(FieldValue);

        exit(TokenValue);
    end;
    //Do not run the approval comments page if request is from portal.

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnBeforeRunApprovalCommentsPage', '', false, false)]
    local procedure OnBeforeRunApprovalCommentsPage(var ApprovalCommentLine: Record "Approval Comment Line"; WorkflowStepInstanceID: Guid; var IsHandle: Boolean)
    begin
        if not GuiAllowed then
            IsHandle := true;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Workflow Response Options", 'OnAfterSetVisibilityOptions', '', false, false)]

    local procedure OnAfterSetVisibilityOptions(var WorkflowStepArgument: Record "Workflow Step Argument"; var ShowApprovalLimitType: Boolean; var ShowApproverUserId: Boolean; var ShowResponseUserID: Boolean)
    begin
        if WorkflowStepArgument."Approver Type" = WorkflowStepArgument."Approver Type"::Hierachy then begin
            ShowApprovalLimitType := false;
            ShowApproverUserId := false;
            ShowResponseUserID := false;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Hr Appraisal Management", IanOnBeforeInitializeAppraisal, '', false, false)]
    local procedure IanOnBeforeInitializeAppraisal(AppraisalCalendar: Record "Appraisal Calender")
    var
        Emp: Record Employee;
        Supervisor: array[3] of Code[50];
        i: Integer;
    begin
        Emp.Reset();
        Emp.SetLoadFields("No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Global Dimension 3 Code", Status);
        Emp.SetRange(Status, Emp.Status::Active);
        IF Emp.FindSet() then begin
            repeat
                Clear(Supervisor);
                //for i := 1 to ArrayLen(GetEmployeeSupervisors(Emp."No.")) do begin
                for i := 1 to 3 do begin
                    Supervisor[i] := GetEmployeeSupervisorsAppraisal(Emp."No.") [i];

                end;
                if Supervisor[1] <> '' then
                    Emp.Validate("Manager No.", GetEmployeeNoFromUserID(Supervisor[1]));
                if Supervisor[2] <> '' then
                    Emp.Validate("Supervisor Two", GetEmployeeNoFromUserID(Supervisor[2]));
                Emp.Modify();
            until Emp.Next() = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Hr Training Management", 'OnbeforeSendTrainingNeedToLineManager', '', false, false)]
    local procedure OnbeforeSendTrainingNeedToLineManager(TrainingNeed: Record "Training Need")
    var
        Supervisor: array[3] of Code[50];
        i: Integer;
        Emp: Record Employee;
    begin
        TrainingNeed.SetLoadFields("Employee No");
        TrainingNeed.TestField("Employee No");
        Clear(Supervisor);
        //for i := 1 to ArrayLen(GetEmployeeSupervisors(Emp."No.")) do begin
        for i := 1 to 3 do begin
            Supervisor[i] := GetEmployeeSupervisors(TrainingNeed."Employee No") [i];
        end;
        Emp.Get(TrainingNeed."Employee No");
        if (Supervisor[1] <> '') and (Emp."Manager No." <> Supervisor[1]) then begin
            Emp.Validate("Manager No.", GetEmployeeNoFromUserID(Supervisor[1]));
            Emp.Modify();
            Commit();
        end;

    end;

    Procedure GetEmployeeNoFromUserID(UserID: Code[50]): Code[20]
    var
        UserSetup: Record "User Setup";
        Employee: Record Employee;
    begin
        UserSetup.Get(UserID);
        exit(UserSetup."Employee No.");
    end;

    Procedure CheckIfUserIsOnLeave(UserID: Code[50]; DateToCheck: Date; var Reliever: Code[50]): Boolean
    var
        LeaveApplication: Record "Leave Application";
        UserSetup: Record "User Setup";
        Employee: Record Employee;
    begin
        UserSetup.Get(UserID);
        Employee.Get(UserSetup."Employee No.");
        LeaveApplication.Reset();
        LeaveApplication.SetRange("Employee No", Employee."No.");
        LeaveApplication.SetRange("Leave Status", LeaveApplication."Leave Status"::Approved);
        LeaveApplication.SetFilter("End Date", '>=%1', DateToCheck);
        LeaveApplication.SetFilter("Start Date", '<=%1', DateToCheck);
        if LeaveApplication.FindFirst() then begin
            Reliever := LeaveApplication."Reliever";
            exit(true);
        end
        else begin
            Reliever := '';
            exit(false);
        end;
    end;


    procedure CreateCalendar(LeaveLedgerEntries: Record "Leave Ledger Entries")
    var
        CalendarEntries: Record "Calendar Entries";
        Emp: Record Employee;
        CalendarDate: Date;
        Factory: Codeunit IanSoftFactory;
        LeaveType: Record "Leave Types";
        IncludeNonWorkingDays: Boolean;
    begin
        LeaveType.Get(LeaveLedgerEntries."Leave Type");
        IncludeNonWorkingDays := LeaveType."Inclusive of Non Working Days";
        CalendarDate := LeaveLedgerEntries."Start Date";
        while CalendarDate <= LeaveLedgerEntries."End Date" do begin
            if Factory.IsNonWorkingDay(CalendarDate, IncludeNonWorkingDays, IncludeNonWorkingDays, IncludeNonWorkingDays) then
                break;
            CalendarEntries.Reset();
            CalendarEntries.SetRange("Emp No.", LeaveLedgerEntries."Employee No.");
            CalendarEntries.SetRange("Date", CalendarDate);
            if not CalendarEntries.FindFirst() then begin
                CalendarEntries.Init();
                CalendarEntries."Emp No." := LeaveLedgerEntries."Employee No.";
                CalendarEntries."Date" := CalendarDate;
                CalendarEntries.Insert(true);
            end;
            CalendarDate := CalendarDate + 1;
        end;
    end;

    procedure IsLeaveRecalled(EmpNo: Code[20]; LeaveDate: Date; LeaveType: Code[20]): Boolean
    var
        LeaveRecall: Record "Leave Ledger Entries";
    begin
        LeaveRecall.Reset();
        LeaveRecall.SetRange("Employee No.", EmpNo);
        LeaveRecall.SetRange("Leave Type", LeaveType);
        LeaveRecall.SetFilter("Start Date", '<=%1', LeaveDate);
        LeaveRecall.SetFilter("End Date", '=%1', LeaveDate);
        LeaveRecall.setrange("Leave Action", LeaveRecall."Leave Action"::Recall);
        if LeaveRecall.FindFirst() then begin
            exit(true);
        end else begin
            exit(false);
        end;
    end;

    Procedure GetLeavePlans(Calendar: Code[20]; EmpNo: Code[20])Res: Text
    var
        LeavePlanLines: Record "Leave Plan Lines";
        Emp: Record Employee;
        JObj: JsonObject;
        JArray: JsonArray;
    begin
        //Get the leave plans for the employee and those he supervises.
        Clear(JObj);
        Clear(JArray);
        Clear(Res);

        LeavePlanLines.Reset();
        LeavePlanLines.SetRange("Leave Calender", Calendar);
        LeavePlanLines.SetRange("Employee Code.", EmpNo);
        if LeavePlanLines.FindSet() then begin
            repeat
                Clear(JObj);
                JObj.Add('Employee Code', LeavePlanLines."Employee Code.");
                JObj.Add('Employee Name', LeavePlanLines."Employee Name");
                JObj.Add('Leave Type', LeavePlanLines."Leave Type Description");
                JObj.Add('Start Date', Format(LeavePlanLines."Start Date"));
                JObj.Add('End Date', Format(LeavePlanLines."End Date"));
                JArray.Add(JObj);
            until LeavePlanLines.Next() = 0;
        end;
        //if Employee is top level manager, get leave plans of employees under him and those under supervisors below him

        Emp.Reset();
        Emp.SetRange("No.", EmpNo);
        Emp.SetRange("Manager No.", EmpNo);
        if Emp.FindSet() then begin
            repeat
               leavePlanLines.Reset();
                leavePlanLines.SetRange("Leave Calender", Calendar);
                leavePlanLines.SetRange("Employee Code.", Emp."No.");
                if leavePlanLines.FindSet() then begin
                    repeat
                        Clear(JObj);
                        JObj.Add('Employee Code', leavePlanLines."Employee Code.");
                        JObj.Add('Employee Name', leavePlanLines."Employee Name");
                        JObj.Add('Leave Type', leavePlanLines."Leave Type Description");
                        JObj.Add('Start Date', Format(leavePlanLines."Start Date"));
                        JObj.Add('End Date', Format(leavePlanLines."End Date"));
                        JArray.Add(JObj);
                    until leavePlanLines.Next() = 0;
                end;
            until Emp.Next() = 0;
        end;
        if JArray.Count() > 0 then begin
            JObj.Add('Leave Plans', JArray);
            JObj.WriteTo(Res);
            exit(Res);
        end else begin
            exit('');
        end;
    end;

    procedure GetLeaveApplications(Calendar: Code[20]; EmpNo: Code[20]): Text
    var
        LeaveApplication: Record "Leave Application";
        Emp: Record Employee;
        JObj: JsonObject;
        JArray: JsonArray;
        Res: Text;
    begin
        Clear(JObj);
        Clear(JArray);
        Clear(Res);

        LeaveApplication.Reset();
        LeaveApplication.SetRange("Leave Calender Code", Calendar);
        LeaveApplication.SetRange("Employee No", EmpNo);
        if LeaveApplication.FindSet() then begin
            repeat
                Clear(JObj);
                JObj.Add('Employee Code', LeaveApplication."Employee No");
                JObj.Add('Employee Name', LeaveApplication."Employee Name");
                JObj.Add('Leave Type', LeaveApplication."Leave Type Decription");
                JObj.Add('Start Date', Format(LeaveApplication."Start Date"));
                Jobj.Add('No. of Days', Format(LeaveApplication."Days Applied"));
                JObj.Add('End Date', Format(LeaveApplication."End Date"));
                Jobj.Add('Releiver', LeaveApplication."Reliever Name");
                JArray.Add(JObj);
            until LeaveApplication.Next() = 0;
        end;

        Emp.Reset();
        Emp.SetRange("No.", EmpNo);
        Emp.SetRange("Manager No.", EmpNo);
        if Emp.FindSet() then begin
            repeat
                LeaveApplication.Reset();
                LeaveApplication.SetRange("Leave Calender Code", Calendar);
                LeaveApplication.SetRange("Employee No", Emp."No.");
                if LeaveApplication.FindSet() then begin
                    repeat
                        Clear(JObj);
                        JObj.Add('Employee Code', LeaveApplication."Employee No");
                JObj.Add('Employee Name', LeaveApplication."Employee Name");
                JObj.Add('Leave Type', LeaveApplication."Leave Type Decription");
                JObj.Add('Start Date', Format(LeaveApplication."Start Date"));
                Jobj.Add('No. of Days', Format(LeaveApplication."Days Applied"));
                JObj.Add('End Date', Format(LeaveApplication."End Date"));
                Jobj.Add('Releiver', LeaveApplication."Reliever Name");
                        JArray.Add(JObj);
                    until LeaveApplication.Next() = 0;
                end;
            until Emp.Next() = 0;
        end;

        if JArray.Count() > 0 then begin
            JObj.Add('Leave Applications', JArray);
            JObj.WriteTo(Res);
            exit(Res);
        end else begin
            exit('');
        end;
    end;

    Procedure GetAllEmployeesDirectlySupervisedByEmp(EmpNo: Code[20])Res: Text
    var
        Emp: Record Employee;
        JObj: JsonObject;
        JArray: JsonArray;
        ParentObj: JsonObject;
        begin
        Clear(JObj);
        Clear(JArray);
        Clear(Res);
        Emp.Reset();
        Emp.SetRange("Manager No.", EmpNo);
        Emp.SetRange(Status, Emp.Status::Active);
        if Emp.FindSet() then begin
            repeat
                Clear(JObj);
                JObj.Add('Employee Code', Emp."No.");
                JObj.Add('Employee Name', Emp.FullName());
                JObj.Add('Job Title', Emp."Job Title");
                JObj.Add('Division', Emp."Global Dimension 1 Code");
                JObj.Add('Department', Emp."Global Dimension 2 Code");
                JArray.Add(JObj);
            until Emp.Next() = 0;
        end;
        JArray.WriteTo(Res);
        exit(Res);
        end;
        //  Get the employees supervised by the employee and those supervised by the supervisors below him using organisation structure
        //e.g if emp is a top level manager, get all employees supervised by him and those supervised by the supervisors below him
        Procedure GetAllEmployeesSupervisedByEmp(EmpNo: Code[20])Res: Text
    var
        Emp: Record Employee;
        DirectEmp: Record Employee;
        JObj: JsonObject;
        JArray: JsonArray;
        JArr: JsonArray;
        ArrText: Text;
        begin
        Clear(JObj);
        Clear(JArray);
        Clear(JArr);
        DirectEmp.Reset();
        DirectEmp.SetRange("Manager No.", EmpNo);
        DirectEmp.SetRange(Status, DirectEmp.Status::Active);
        if DirectEmp.FindSet() then begin
            repeat
                Clear(Emp);
                Emp.Get(DirectEmp."No.");
                Clear(JObj);
                JObj.Add('Employee Code', Emp."No.");
                JObj.Add('Employee Name', Emp.FullName());
                JObj.Add('Job Title', Emp."Job Title");
                JObj.Add('Division', Emp."Global Dimension 1 Code");
                JObj.Add('Department', Emp."Global Dimension 2 Code");
                 Clear(JArr);
                 ArrText := '';
                 ArrText := GetAllEmployeesDirectlySupervisedByEmp(Emp."No.");
                if ArrText <> '[]' then begin
                    JArr.ReadFrom(ArrText);
                end;
                if JArr.Count() > 0 then
                JArray.Add(JArr);
                JArray.Add(JObj);
            until DirectEmp.Next() = 0;
        end;
        JArray.WriteTo(Res);
        exit(Res);
    end;

    Procedure ChangeManagers(DimensionCode: Code[20]; DimensionValue: Code[20]; CurrHead: Code[20]; NewHead: Code[20])
    var
        AppraisalHeader: Record "Appraisal Header";
        AppraisalHeaderb: Record "Appraisal Header";
        Emp: Record Employee;
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        GeneralLedgerSetup.Get();
        Emp.Reset();
        if GeneralLedgerSetup."Shortcut Dimension 1 Code" = DimensionCode then
            Emp.SetRange("Global Dimension 1 Code", DimensionValue)
        else if GeneralLedgerSetup."Shortcut Dimension 2 Code" = DimensionCode then
            Emp.SetRange("Global Dimension 2 Code", DimensionValue)
        else if GeneralLedgerSetup."Shortcut Dimension 3 Code" = DimensionCode then
            Emp.SetRange("Global Dimension 3 Code", DimensionValue);
        Emp.SetRange(Status, Emp.Status::Active);
        Emp.SetRange("Manager No.", CurrHead);
        if Emp.FindSet() then begin
            repeat
                Emp.Validate("Manager No.", NewHead);
                Emp.Modify();
            until Emp.Next() = 0;
        end;

        Emp.Reset();
        if GeneralLedgerSetup."Shortcut Dimension 1 Code" = DimensionCode then
            Emp.SetRange("Global Dimension 1 Code", DimensionValue)
        else if GeneralLedgerSetup."Shortcut Dimension 2 Code" = DimensionCode then
            Emp.SetRange("Global Dimension 2 Code", DimensionValue)
        else if GeneralLedgerSetup."Shortcut Dimension 3 Code" = DimensionCode then
            Emp.SetRange("Global Dimension 3 Code", DimensionValue);
        Emp.SetRange(Status, Emp.Status::Active);
        Emp.SetRange("Supervisor Two", CurrHead);
        if Emp.FindSet() then begin
            repeat
                Emp.Validate("Supervisor Two", NewHead);
                Emp.Modify();
            until Emp.Next() = 0;
        end;

        AppraisalHeader.Reset();
        AppraisalHeader.SetRange("Goal Setting Status", AppraisalHeader."Goal Setting Status"::New);
        AppraisalHeader.SetRange("Supervisor No", CurrHead);
        if AppraisalHeader.FindSet() then begin
            repeat
                AppraisalHeader.Validate("Supervisor No", NewHead);
                AppraisalHeader.Modify();
            until AppraisalHeader.Next() = 0;
        end;
        AppraisalHeaderb.Reset();
        AppraisalHeaderb.Setfilter("Goal Setting Status", '%1|%2', AppraisalHeaderb."Goal Setting Status"::New, AppraisalHeaderb."Goal Setting Status"::"Supervisor Level");
        AppraisalHeaderb.SetRange("Supervisor Two", CurrHead);
        if AppraisalHeaderb.FindSet() then begin
            repeat
                AppraisalHeaderb.Validate("Supervisor Two", NewHead);
                AppraisalHeaderb.Modify();
            until AppraisalHeaderb.Next() = 0;
        end;

        AppraisalHeader.Reset();
        AppraisalHeader.SetRange("EY Appraisal Status", AppraisalHeader."EY Appraisal Status"::"Appraisee Level");
        AppraisalHeader.SetRange("Supervisor No", CurrHead);
        if AppraisalHeader.FindSet() then begin
            repeat
                AppraisalHeader.Validate("Supervisor No", NewHead);
                AppraisalHeader.Modify();
            until AppraisalHeader.Next() = 0;
        end;
        AppraisalHeaderb.Reset();
        AppraisalHeaderb.Setfilter("EY Appraisal Status", '%1|%2|%3', AppraisalHeaderb."EY Appraisal Status"::"Appraisee Level", AppraisalHeaderb."EY Appraisal Status"::"Supervisor Level", AppraisalHeaderb."EY Appraisal Status"::"Agreement Level");
        AppraisalHeaderb.SetRange("Supervisor Two", CurrHead);
        if AppraisalHeaderb.FindSet() then begin
            repeat
                AppraisalHeaderb.Validate("Supervisor Two", NewHead);
                AppraisalHeaderb.Modify();
            until AppraisalHeaderb.Next() = 0;
        end;

    end;
}