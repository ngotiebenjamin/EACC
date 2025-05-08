pageextension 52203426 "Employee List Ext" extends "Employee List"
{
    //DeleteAllowed = false;
    PromotedActionCategories = 'New,Process,Report,Employee,Navigate,Request Approval,Workflow,Attachments';

    layout
    {
        addafter("First Name")
        {
            field("&Middle Name"; Rec."Middle Name")
            {
                ApplicationArea = all;
            }
        }
        addlast(Control1)
        {
            field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
            {
                ApplicationArea = All;
            }
            field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
            {
                ApplicationArea = All;
            }
        }
        // Add changes to page layout here
        addafter(Control1905767507)
        {
            part(Control5; "Employee Statistics Factbox")
            {
                ApplicationArea = all;
                SubPageLink = "No." = FIELD("No.");
            }
            part(Control17; "Leave Statistics Factbox")
            {
                ApplicationArea = all;
                SubPageLink = "No." = FIELD("No.");
            }
        }
    }
    actions
    {
        // modify("Mi&sc. Article Information")
        // {
        //     Caption = 'Asset Assignment';
        // }
        addbefore(AlternativeAddresses)
        {
            action("Delete Employees")
            {
                ApplicationArea = All;
                Image = Delete;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    Employee: Record Employee;
                begin
                    if CONFIRM('Do you want to delete all employees?') then begin
                        If ((UserId <> 'HENRY') and (UserId <> 'CAROLINE')) then
                            Error('Only Henry/Caroline can Delete');
                        Employee.Reset();
                        Employee.SetFilter("No.", '<>%1', '');
                        Employee.DeleteAll(true);
                        Message('All Employees Deleted');
                    end;
                end;
            }

            action("Contract Details")
            {
                ApplicationArea = All;
                Image = ContractPayment;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Employee Contract Details";
                RunPageLink = "Employee No" = FIELD("No.");
            }
        }
        addafter(AlternativeAddresses)
        {
            action(Beneficiaries)
            {
                ApplicationArea = all;
                Caption = 'Beneficiaries';
                Image = BulletList;
                RunObject = Page "Employee Beneficiaries";
                RunPageLink = "Employee No." = FIELD("No.");
                ToolTip = 'Open the list of relatives that are registered for the employee.';
            }
        }
        addafter("Q&ualifications")
        {
            action("<Page Employee Work History>")
            {
                ApplicationArea = all;
                Caption = 'Work History';
                Image = Workdays;
                RunObject = Page "Employee Work History";
                RunPageLink = "Employee No." = FIELD("No.");
                ToolTip = 'Open the list of qualifications that are registered for the employee.';
            }
            action("Trainings")
            {
                ApplicationArea = all;
                Image = Translations;
                RunObject = Page "Training Application List";
                RunPageLink = "Employee No" = FIELD("No."), Status = const(Closed);
            }
            action("Appraisals")
            {
                ApplicationArea = all;
                Image = ApplicationWorksheet;
                RunObject = Page "Closed Appraisal";
                RunPageLink = "Employee No" = FIELD("No."), "EY Appraisal Status" = const(Closed);
            }
            action("<Page Proffesional Bodies>")
            {
                ApplicationArea = all;
                Caption = 'Proffesional Bodies';
                Image = Company;
                RunObject = Page "Employee Proffessional Bodies";
                RunPageLink = "Employee No." = FIELD("No.");
                ToolTip = 'Open the list of qualifications that are registered for the employee.';
            }
            action("<Page Medical Dependants>")
            {
                ApplicationArea = all;
                Caption = 'Medical Dependats';
                Image = Relatives;
                RunObject = Page "Employee Dependants";
                RunPageLink = "Employee No." = FIELD("No.");
                ToolTip = 'Open the list of qualifications that are registered for the employee.';
            }
        }
        addafter("A&bsences")
        {
            action("<Page Employee Languages>")
            {
                ApplicationArea = all;
                Caption = 'Langauges';
                Image = Language;
                RunObject = Page "Employee Languages";
                RunPageLink = "Employee No" = FIELD("No.");
                ToolTip = 'View absence information for the employee.';
            }
        }
        addlast("E&mployee")
        {
            action("Initiate Sick Leave")
            {
                ApplicationArea = All;
                Image = ImplementRegAbsence;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin

                    if not Confirm('Are you sure you want to initiate sick leave for employee no. ' + Format(Rec."No.") + ' ?') then
                        exit;
                    LeaveTypes.Reset();
                    LeaveTypes.SetRange("Unlimited Days", true);
                    if LeaveTypes.FindFirst() then
                        IanSoftFactory.IanCreateLeaveApplication(Rec."No.", LeaveTypes.Code)
                    else
                        Error('No leave type adhering to the filter(s) (%1) was found', LeaveTypes.GetFilters);
                end;
            }
            action("Convert overtime to Leave")
            {
                ApplicationArea = All;
                Image = Compress;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = OvertimeActionVisible;
                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to convert overtime for Employee ' + Format(Rec."No.") + ' To leave days') then
                        exit;

                    IanSoftFactory.IanOnConvertOvertimeToLeave(Rec);
                    Message('Successfully Converted, Please check Leave Balance of the employee');
                end;
            }
            action(Payslip)
            {
                ApplicationArea = All;
                Image = "Report";
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;

                trigger OnAction()
                begin

                    REPORT.Run(Report::"Individual Payslip", true, false, Rec);
                end;
            }
            action("End Probation Period")
            {
                ApplicationArea = All;
                Image = Close;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to end probation period?') then
                        exit;

                    SelectedOption := StrMenu(Text0001, 3, 'How do you wish to proceed?');
                    if SelectedOption = 1 then begin
                        Clear(ProbationExtension);
                        ProbationExtension.RunModal();
                        Rec."Reasons For Extension" := ProbationExtension.IanGetReasons;
                        Evaluate(Rec."Probabtion Extended By", ProbationExtension.IanGetExtensionPeriod());
                        if Rec.Modify then
                            Message('Successfully extended');
                    end;


                    if SelectedOption = 2 then begin
                        HumanResSetup.Get;
                        HumanResSetup.TestField("Exit Nos");
                        EmployeeExit.Init;
                        GeneratedExitNo := NoSeriesManagement.GetNextNo(HumanResSetup."Exit Nos", 0D, true);
                        EmployeeExit."Exit No" := GeneratedExitNo;
                        EmployeeExit."Employee No" := Rec."No.";
                        EmployeeExit.Validate("Employee No");
                        if EmployeeExit.Insert then
                            Message('Employee exit no. %1 has been generated/Initiated', GeneratedExitNo);
                    end;


                    if SelectedOption = 3 then begin
                        Rec."Nature Of Employment" := Rec."Nature Of Employment"::Permanent;
                        if Rec.Modify then
                            Message('Successfully confirmed');
                    end;
                end;
            }
            action("Confirmation Letter")
            {
                ApplicationArea = All;
                Image = "Report";
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    Rec.Reset();
                    Rec.SetRange("No.", Rec."No.");
                    REPORT.Run(Report::"Confirmation Letter", true, false, Rec);
                end;
            }
        }
    }
    trigger OnAfterGetCurrRecord()
    begin
        SetNoFieldVisible;
        ControlAppearance;
        SetControlAppearance;
        DateCalculation;
    end;

    trigger OnAfterGetRecord()
    begin
        SetNoFieldVisible;
        ControlAppearance;
        SetControlAppearance;
        DateCalculation;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Employee Status" := Rec."Employee Status"::New;
        Rec."Nature Of Employment" := Rec."Nature Of Employment"::Contract;
    end;

    trigger OnOpenPage()
    begin
        SetNoFieldVisible;
        ControlAppearance;
        SetControlAppearance
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if not (Rec."Employee Status" in [Rec."Employee Status"::New]) then
            exit;    //Rec.Testfield("Employment Date");
        //Rec.Testfield("Birth Date");
    end;

    local procedure SetNoFieldVisible()
    var
        DocumentNoVisibility: Codeunit DocumentNoVisibility;
    begin
        if not (Rec."Employee Status" in [Rec."Employee Status"::New]) then
            NoFieldVisible := true
        else
            NoFieldVisible := false;
        NoFieldVisible := DocumentNoVisibility.EmployeeNoIsVisible;
        if Rec."Birth Date" <> 0D then begin
            Rec.Age := HRDates.DetermineAge(Rec."Birth Date", Today);
            //Rec.Modify(true);
        end;
        if Rec."Employment Date" <> 0D then begin
            HumanResSetup.Get();
            HumanResSetup.TestField("Retirement Age");
            if Rec."Birth Date" <> 0D then
                Rec."Period To Retirement" := HRDates.DetermineAge(Today, CalcDate(HumanResSetup."Retirement Age", Rec."Birth Date"));
            if Rec."Employment Date" <> 0D then
                Rec."Service Period" := HRDates.DetermineAge(Rec."Employment Date", Today);
            //Rec.Modify(true);
        end;
    end;

    local procedure ControlAppearance()
    begin
        if Rec.Status in [Rec.Status::Active] then begin
            ApprovedEditable := false;
            PostingDetailsVisible := true;
        end else begin
            PostingDetailsVisible := false;
            ApprovedEditable := true;
        end;
        if Rec."No." = '' then
            GroupEditable := false
        else
            GroupEditable := true;
        if Rec."Employee Status" in [Rec."Employee Status"::New] then
            SendApprovalVisible := true
        else
            SendApprovalVisible := false;
        TerminationEditable := false;
        if Rec."Employee Status" in [Rec."Employee Status"::"Pending Approval"] then begin
            ApprovedEditable := false;
            PostingDetailsVisible := false;
            CancelApprovalVisible := true;
        end else begin
            CancelApprovalVisible := false;
        end;
        if UserSetup.Get(UserId) then begin
            if UserSetup."Is HR Admin" then
                OvertimeActionVisible := true
            else
                OvertimeActionVisible := false;
        end else
            OvertimeActionVisible := false;
        if Rec.Disabled then
            DisabledEditable := true
        else
            DisabledEditable := false;
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;

    local procedure DateCalculation()
    begin
        Rec.Age := '';
        LengthOfService := '';
        RetirementDate := '';
        //Recalculate Important Dates
        if (Rec."Termination Date" = 0D) then begin
            if (Rec."Birth Date" <> 0D) then
                Rec.Age := Dates.DetermineAge(Rec."Birth Date", Today);
            if (Rec."Employment Date" <> 0D) then
                if (Rec."Birth Date" <> 0D) then begin
                    D := CalcDate('<+60Y>', Rec."Birth Date");
                    RetirementDate := Format(D);
                end;
        end;
    end;

    var
        Dates: Codeunit "HR Dates";
        LengthOfService: Text[100];
        RetirementDate: Text[100];
        D: Date;
        NoFieldVisible: Boolean;
        UserSetup: Record "User Setup";
        HRDates: Codeunit "HR Dates";
        HumanResSetup: Record "Human Resources Setup";
        ApprovalsMgmt: Codeunit "Approvals Mgmt. Ext";
        PostingDetailsVisible: Boolean;
        ApprovedEditable: Boolean;
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        SendApprovalVisible: Boolean;
        CancelApprovalVisible: Boolean;
        OvertimeActionVisible: Boolean;
        TerminationEditable: Boolean;
        DisabledEditable: Boolean;
        GroupEditable: Boolean;
        ApprovalEntry: Record "Approval Entry";
        HouseDetailsVisible: Boolean;
        IanSoftFactory: Codeunit IanSoftFactory;
        LeaveTypes: Record "Leave Types";
        Text0001: Label 'Extend,Terminate,Confirm';
        SelectedOption: Integer;
        ProbationExtension: Page "Probation Extension";
        EmployeeExit: Record "Employee Exit";
        NoSeriesManagement: Codeunit "No. Series";
        GeneratedExitNo: Code[10];

}