page 52203452 "Arch Employee Card"
{
    Caption = 'Employee Card';
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = Employee;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    Visible = NoFieldVisible;
                }
                field(Title; Rec.Title)
                {
                    Applicationarea = all;
                }
                field("First Name"; Rec."First Name")
                {
                    ApplicationArea = all;
                    Importance = Promoted;
                    ShowMandatory = true;
                    ToolTip = 'Specifies the employee''s first name.';
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the employee''s middle name.';
                }
                field("Last Name"; Rec."Last Name")
                {
                    ApplicationArea = all;
                    ShowMandatory = true;
                    ToolTip = 'Specifies the employee''s last name.';
                }
                field("Full Name"; Rec."Full Name")
                {
                    Applicationarea = all;
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = Advanced;
                    ToolTip = 'Specifies the employee''s gender.';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the country/region of the address.';
                }
                field("County of Origin"; Rec."County of Origin")
                {
                    Applicationarea = all;
                }
                field("Sub-County"; Rec."Sub-County")
                {
                    Applicationarea = all;
                }
                field(Location; Rec.Location)
                {
                    Applicationarea = all;
                }
                field("Sub-Location"; Rec."Sub-Location")
                {
                    Applicationarea = all;
                }
                field(Village; Rec.Village)
                {
                    Applicationarea = all;
                }
                field("Ethnic Origin"; Rec."Ethnic Origin")
                {
                    Applicationarea = all;
                }
                field("National ID"; Rec."National ID")
                {
                    Applicationarea = all;
                }
                field("Passport Number"; Rec."Passport Number")
                {
                    Applicationarea = all;
                }
                field("Marital Status"; Rec."Marital Status")
                {
                    Applicationarea = all;
                }
                field(Religion; Rec.Religion)
                {
                    Applicationarea = all;
                }
                field("Driving License"; Rec."Driving License")
                {
                    Applicationarea = all;
                }
                field("User ID"; Rec."User ID")
                {
                    Applicationarea = all;
                }
                field("Health Conditions"; Rec."Health Conditions")
                {
                    MultiLine = true;
                    RowSpan = 4;
                    Applicationarea = all;
                }
            }
            group(Communication)
            {
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = all;
                    Caption = 'Phone No.';
                    ToolTip = 'Specifies the employee''s telephone number.';
                }
                field("Alternative Phone No."; Rec."Mobile Phone No.")
                {
                    Caption = 'Alternative Phone No.';
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = all;
                    Caption = 'Private Email';
                    Importance = Promoted;
                    ToolTip = 'Specifies the employee''s private email address.';
                }
                field("Company E-Mail"; Rec."Company E-Mail")
                {
                    ApplicationArea = all;
                    ExtendedDatatype = EMail;
                    ToolTip = 'Specifies the employee''s email address at the company.';
                }
                field(Address; Rec.Address)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the employee''s address.';
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the postal code.';
                }
                field(City; Rec.City)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the city of the address.';
                }
                field("Address 2"; Rec."Address 2")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies additional address information.';
                }
                field("Alt. Address Code"; Rec."Alt. Address Code")
                {
                    ApplicationArea = Advanced;
                    ToolTip = 'Specifies a code for an alternate address.';
                }
            }
            group("Important Dates")
            {
                Caption = 'Important Dates';
                field("Birth Date"; Rec."Birth Date")
                {
                    Applicationarea = all;
                }
                field(Age; Rec.Age)
                {
                    Applicationarea = all;
                }
                field("Employment Date"; Rec."Employment Date")
                {
                    ApplicationArea = all;
                    Caption = 'Secondment Date';
                    Importance = Promoted;
                    ToolTip = 'Specifies the date when the employee began to work for the company.';
                }
                field("Service Period"; Rec."Service Period")
                {
                    Applicationarea = all;
                }
                field("Period To Retirement"; Rec."Period To Retirement")
                {
                    Applicationarea = all;
                }
                field("Contract Start Date"; Rec."Contract Start Date")
                {
                    Applicationarea = all;
                }
                field("Contract End Date"; Rec."Contract End Date")
                {
                    Applicationarea = all;
                }
                field("Date of joining Medical Scheme"; Rec."Date of joining Medical Scheme")
                {
                    Applicationarea = all;
                }
            }
            group("Job Details")
            {
                field(Grade; Rec.Grade)
                {
                    Applicationarea = all;
                }
                field(Pointer; Rec.Pointer)
                {
                    Applicationarea = all;
                }
                field("Payroll Grade"; Rec."Payroll Grade")
                {
                    Editable = false;
                    Applicationarea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Caption = 'Job Code';
                    Applicationarea = all;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Caption = 'Job Title';
                    Applicationarea = all;
                    Editable = false;
                }
                field("Nature Of Employment"; Rec."Nature Of Employment")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 6 Code"; Rec."Global Dimension 6 Code")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Caption = 'Division';
                    Applicationarea = all;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Caption = 'Department';
                    Applicationarea = all;
                }
                field("Global Dimension 3 Code"; Rec."Global Dimension 3 Code")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 4 Code"; Rec."Global Dimension 4 Code")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 5 Code"; Rec."Global Dimension 5 Code")
                {
                    Applicationarea = all;
                }
                field("Manager No."; Rec."Manager No.")
                {
                    Caption = 'Line manager';
                    Applicationarea = all;
                }
                field("Overview Manager"; Rec."Overview Manager")
                {
                    Caption = 'Overview Manager';
                    Applicationarea = all;
                }
                field("Grant Approver"; Rec."Grant Approver")
                {
                    Applicationarea = all;
                }
                field("Long Term"; Rec."Long Term")
                {
                    Editable = false;
                    Applicationarea = all;
                }
                field(Disabled; Rec.Disabled)
                {
                    Applicationarea = all;
                    trigger OnValidate()
                    begin
                        if Rec.Disabled then
                            DisabledEditable := true
                        else
                            DisabledEditable := false;
                    end;
                }
                field("Type of Employee"; Rec."Type of Employee")
                {
                    Applicationarea = all;
                }
                field("Probation Status"; Rec."Probation Status")
                {
                    Applicationarea = all;
                }
                group(Control31)
                {
                    Editable = DisabledEditable;

                    ShowCaption = false;
                    Visible = DisabledEditable;
                    field("Disability Id"; Rec."Disability Id")
                    {
                        Applicationarea = all;
                    }
                }
                field("Covered Medically"; Rec."Covered Medically")
                {
                    Applicationarea = all;
                }
                field("Employe Status"; Rec."Employee Status")
                {
                    ApplicationArea = all;
                    Importance = Promoted;
                    ToolTip = 'Specifies the employment status of the employee.';
                }
            }
            group(Payments)
            {
                Caption = 'Payments';
                field("Payment Methods"; Rec."Payment Methods")
                {
                    Applicationarea = all;
                }
                field(Currency; Rec.Currency)
                {
                    Applicationarea = all;
                }
                field("KRA Number"; Rec."KRA Number")
                {
                    Applicationarea = all;
                }
                field("NHIF Number"; Rec."NHIF Number")
                {
                    Applicationarea = all;
                }
                field("NSSF Number"; Rec."NSSF Number")
                {
                    Applicationarea = all;
                }
                field("Employee Posting Group"; Rec."Employee Posting Group")
                {
                    ApplicationArea = all;
                    LookupPageID = "Employee Posting Groups";
                    ToolTip = 'Specifies the employee''s type to link business transactions made for the employee with the appropriate account in the general ledger.';
                }
                field("Bank Code"; Rec."Bank Code")
                {
                    Applicationarea = all;
                }
                field("Bank Name"; Rec."Bank Name")
                {
                    Applicationarea = all;
                }
                field("Bank Branch No."; Rec."Bank Branch No.")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies a number of the bank branch.';
                }
                field("Branch Name"; Rec."Branch Name")
                {
                    Applicationarea = all;
                }
                field("Bank Account No."; Rec."Bank Account No.")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the number used by the bank for the bank account.';
                }
            }
            group("Termination Details")
            {
                Editable = TerminationEditable;
                field("Cause of Inactivity Code"; Rec."Cause of Inactivity Code")
                {
                    ApplicationArea = Advanced;
                    ToolTip = 'Specifies a code for the cause of inactivity by the employee.';
                }
                field("Termination Date"; Rec."Termination Date")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the date when the employee was terminated, due to retirement or dismissal, for example.';
                }
                field("Grounds for Term. Code"; Rec."Grounds for Term. Code")
                {
                    ApplicationArea = Advanced;
                    ToolTip = 'Specifies a termination code for the employee who has been terminated.';
                }
            }
        }
        area(factboxes)
        {
            part(Control4; "Employee Picture")
            {
                ApplicationArea = all;
                SubPageLink = "No." = FIELD("No.");
            }
            systempart(Control2; Links)
            {
                Visible = false;
                Applicationarea = all;
            }
            systempart(Control1; Notes)
            {
                Visible = true;
                Applicationarea = all;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("E&mployee")
            {
                Caption = 'E&mployee';
                Image = Employee;
                action("Contract Details")
                {
                    Image = ContractPayment;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Applicationarea = all;
                    RunObject = Page "Employee Contract Details";
                    RunPageLink = "Employee No" = FIELD("No.");
                }
                action("Co&mments")
                {
                    ApplicationArea = all;
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page "Human Resource Comment Sheet";
                    RunPageLink = "Table Name" = CONST(Employee),
                                  "No." = FIELD("No.");
                    ToolTip = 'View or add comments for the record.';
                }
                action(Dimensions)
                {
                    ApplicationArea = all;
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    RunObject = Page "Default Dimensions";
                    RunPageLink = "Table ID" = CONST(5200),
                                  "No." = FIELD("No.");
                    ShortCutKey = 'Shift+Ctrl+D';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';
                }
                action("&Picture")
                {
                    ApplicationArea = all;
                    Caption = '&Picture';
                    Image = Picture;
                    RunObject = Page "Employee Picture";
                    RunPageLink = "No." = FIELD("No.");
                    ToolTip = 'View or add a picture of the employee or, for example, the company''s logo.';
                }
                action(AlternativeAddresses)
                {
                    ApplicationArea = all;
                    Caption = '&Alternate Addresses';
                    Image = Addresses;
                    RunObject = Page "Alternative Address List";
                    RunPageLink = "Employee No." = FIELD("No.");
                    ToolTip = 'Open the list of addresses that are registered for the employee.';
                }
                action(Beneficiaries)
                {
                    ApplicationArea = all;
                    Caption = 'Beneficiaries';
                    Image = BulletList;
                    RunObject = Page "Employee Beneficiaries";
                    RunPageLink = "Employee No." = FIELD("No.");
                    ToolTip = 'Open the list of relatives that are registered for the employee.';
                }
                action("Employee Relatives")
                {
                    ApplicationArea = all;
                    Caption = '&Relatives';
                    Image = Relatives;
                    RunObject = Page "Employee Relatives";
                    RunPageLink = "Employee No." = FIELD("No.");
                    ToolTip = 'Open the list of relatives that are registered for the employee.';
                }
                action("Employee emergency Contacts")
                {
                    ApplicationArea = all;
                    Caption = 'Emergency Contacts';
                    Image = Calls;
                    RunObject = Page "Employee Emergency Contacts";
                    RunPageLink = "Employee No." = FIELD("No.");
                    ToolTip = 'Open the list of relatives that are registered for the employee.';
                }
                action("Mi&sc. Article Information")
                {
                    ApplicationArea = all;
                    Caption = 'Mi&sc. Article Information';
                    Image = Filed;
                    RunObject = Page "Misc. Article Information";
                    RunPageLink = "Employee No." = FIELD("No.");
                    ToolTip = 'Open the list of miscellaneous articles that are registered for the employee.';
                }
                action("&Confidential Information")
                {
                    ApplicationArea = all;
                    Caption = '&Confidential Information';
                    Image = Lock;
                    RunObject = Page "Confidential Information";
                    RunPageLink = "Employee No." = FIELD("No.");
                    ToolTip = 'Open the list of any confidential information that is registered for the employee.';
                }
                action("Q&ualifications")
                {
                    ApplicationArea = all;
                    Caption = 'Q&ualifications';
                    Image = Certificate;
                    RunObject = Page "Employee Qualifications";
                    RunPageLink = "Employee No." = FIELD("No.");
                    ToolTip = 'Open the list of qualifications that are registered for the employee.';
                }
                action("<Page Employee Work History>")
                {
                    ApplicationArea = all;
                    Caption = 'Work History';
                    Image = Workdays;
                    RunObject = Page "Employee Work History";
                    RunPageLink = "Employee No." = FIELD("No.");
                    ToolTip = 'Open the list of qualifications that are registered for the employee.';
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
                action("A&bsences")
                {
                    ApplicationArea = all;
                    Caption = 'A&bsences';
                    Image = Absence;
                    RunObject = Page "Employee Absences";
                    RunPageLink = "Employee No." = FIELD("No.");
                    ToolTip = 'View absence information for the employee.';
                }
                separator(Separator23)
                {
                }
                action(Grants)
                {
                    Caption = 'Grants';
                    Image = History;
                    Applicationarea = all;
                    RunObject = Page "Employee Donors";
                    RunPageLink = "Employee No" = FIELD("No.");
                }
                separator(Separator61)
                {
                }
                action("Leave Statement")
                {
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    Applicationarea = all;
                    trigger OnAction()
                    begin
                        Commit;
                        Rec.Reset();
                        Rec.SetRange("No.", Rec."No.");
                        REPORT.Run(Report::"Leave Statement", true, false, Rec);
                    end;
                }
                action("Ledger E&ntries")
                {
                    ApplicationArea = all;
                    Caption = 'Ledger E&ntries';
                    Image = VendorLedger;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Employee Ledger Entries";
                    RunPageLink = "Employee No." = FIELD("No.");
                    RunPageView = SORTING("Employee No.")
                                  ORDER(Descending);
                    ShortCutKey = 'Ctrl+F7';
                    ToolTip = 'View the history of transactions that have been posted for the selected record.';
                }
                action("Initiate Sick Leave")
                {
                    Image = ImplementRegAbsence;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Applicationarea = all;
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
                action(Payslip)
                {
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Applicationarea = all;
                    trigger OnAction()
                    begin

                        REPORT.Run(Report::"Individual Payslip", true, false, Rec);
                    end;
                }
                action("Aged Accounts")
                {
                    Image = StepInto;
                    Applicationarea = all;
                    trigger OnAction()
                    begin
                        Rec.Reset();
                        Rec.SetRange("No.", Rec."No.");
                        if Rec.FindFirst() then
                            REPORT.Run(Report::"Offer Letter", true, false, Rec);
                    end;
                }
                action(Attachments)
                {
                    ApplicationArea = All;
                    Caption = 'Attachments';
                    Image = Attach;
                    Promoted = true;
                    PromotedCategory = Category9;
                    ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';

                    trigger OnAction()
                    var
                        DocumentAttachmentDetails: Page "Document Attachment Details";
                        RecRef: RecordRef;
                    begin
                        RecRef.GetTable(Rec);
                        DocumentAttachmentDetails.OpenForRecRef(RecRef);
                        DocumentAttachmentDetails.RunModal;
                    end;
                }
                action("Medical Statement")
                {
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Applicationarea = all;
                    trigger OnAction()
                    begin
                        MedicalLedgerEntries.Reset();
                        MedicalLedgerEntries.SetRange("Employee No.", Rec."No.");
                        if MedicalLedgerEntries.FindFirst() then
                            REPORT.Run(Report::"Employee Next of Kin", true, false, MedicalLedgerEntries);
                    end;
                }
                action("Employee Statement")
                {
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Applicationarea = all;
                    trigger OnAction()
                    begin
                        REPORT.Run(Report::"Job Applications Employees", true, false, Rec);
                    end;
                }
            }
            group(Approvals)
            {
                action("Send Approval Request")
                {
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = SendApprovalVisible;

                    Applicationarea = all;
                    trigger OnAction()
                    begin
                        Rec.TestField("Employee Status", rec."Employee Status"::New);
                        if not Confirm('Are you sure you want to send it for approval?') then
                            exit;

                        if ApprovalsMgmtCust.CheckEmployeeApprovalsWorkflowEnabled(Rec) then begin
                            ApprovalsMgmtCust.OnSendEmployeeForApproval(Rec);
                        end;
                        CurrPage.Close();
                    end;
                }
                action("Cancel Approval Request")
                {
                    Image = CancelApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = CancelApprovalVisible;
                    Applicationarea = all;
                    trigger OnAction()
                    begin
                        Rec.TestField("Employee Status", rec."Employee status"::"Pending Approval");
                        if not Confirm('Are you sure you want to cancel approval request?') then
                            exit;

                        if ApprovalsMgmtCust.CheckEmployeeApprovalsWorkflowEnabled(Rec) then
                            ApprovalsMgmtCust.OnCancelEmployeeApprovalRequest(Rec);
                        CurrPage.Close();
                    end;
                }
                action(Approve)
                {
                    ApplicationArea = All;
                    Caption = 'Approve';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    ToolTip = 'Approve the requested changes.';
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        if not Confirm('Are you sure you want to Approve the document?') then
                            exit;
                        ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RecordId);
                        CurrPage.Close();
                    end;
                }
                action(Reject)
                {
                    ApplicationArea = All;
                    Caption = 'Reject';
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    ToolTip = 'Reject the approval request.';
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        if not Confirm('Are you sure you want to Reject the document?') then
                            exit;
                        ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RecordId);
                        CurrPage.Close;
                    end;
                }
                action(Delegate)
                {
                    ApplicationArea = All;
                    Caption = 'Delegate';
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Category4;
                    ToolTip = 'Delegate the approval to a substitute approver.';
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        if not Confirm('Are you sure you want to Approve the document?') then
                            exit;
                        ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RecordId);
                        CurrPage.Close();
                    end;
                }
                action(Comment)
                {
                    ApplicationArea = All;
                    Caption = 'Comments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Category4;
                    ToolTip = 'View or add comments for the record.';
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetNoFieldVisible;
        IanControlAppearance;
        SetControlAppearance
    end;

    trigger OnAfterGetRecord()
    begin
        SetNoFieldVisible;
        IanControlAppearance;
        SetControlAppearance
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Type of Employee" := Rec."Type of Employee"::Arch;
        Rec."Employee Status" := Rec."Employee Status"::New;
    end;

    trigger OnOpenPage()
    begin
        SetNoFieldVisible;
        IanControlAppearance;
        SetControlAppearance
    end;

    var
        ShowMapLbl: Label 'Show on Map';
        NoFieldVisible: Boolean;
        UserSetup: Record "User Setup";
        IanSoftFactory: Codeunit IanSoftFactory;
        LeaveTypes: Record "Leave Types";
        HRDates: Codeunit "HR Dates";
        HumanResSetup: Record "Human Resources Setup";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";

        ApprovalsMgmtCust: Codeunit "Approvals Mgmt. Ext";
        PostingDetailsVisible: Boolean;
        ApprovedEditable: Boolean;
        RequestForOtherEditable: Boolean;
        RequestLines: Record "Request Lines";
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        SendApprovalVisible: Boolean;
        CancelApprovalVisible: Boolean;
        CreateSickLeaveActionVisible: Boolean;
        OvertimeActionVisible: Boolean;
        Text0001: Label 'Extend,Terminate,Confirm';
        SelectedOption: Integer;
        ProbationExtension: Page "Probation Extension";
        EmployeeExit: Record "Employee Exit";
        NoSeriesManagement: Codeunit "No. Series";
        GeneratedExitNo: Code[10];
        SenderName: Text;
        SenderAddress: Text;
        Recepient: Text;
        Body: Text;
        Subject: Text;
        MedicalLedgerEntries: Record "Medical Ledger Entries";
        DisabledEditable: Boolean;
        TerminationEditable: Boolean;

    local procedure SetNoFieldVisible()
    var
        DocumentNoVisibility: Codeunit DocumentNoVisibility;
    begin
        NoFieldVisible := DocumentNoVisibility.EmployeeNoIsVisible;
        if Rec."Birth Date" <> 0D then begin
            Rec.Age := HRDates.DetermineAge(Rec."Birth Date", Today);
            Rec.Modify(true);
        end;

        if Rec."Employment Date" <> 0D then begin
            HumanResSetup.Get();
            HumanResSetup.TestField("Retirement Age");
            if Rec."Birth Date" <> 0D then
                Rec."Period To Retirement" := HRDates.DetermineAge(Today, CalcDate(HumanResSetup."Retirement Age", Rec."Birth Date"));
            Rec."Service Period" := HRDates.DetermineAge(Rec."Employment Date", Today);
            Rec.Modify(true);
        end;
    end;

    local procedure IanControlAppearance()
    begin
        if Rec."Employee Status" in [Rec."Employee Status"::Active] then begin
            ApprovedEditable := false;
            PostingDetailsVisible := true;
        end else begin
            PostingDetailsVisible := false;
            ApprovedEditable := true;
        end;

        if rec."Employee Status" in [rec."Employee Status"::New] then
            SendApprovalVisible := true
        else
            SendApprovalVisible := false;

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
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;
}

