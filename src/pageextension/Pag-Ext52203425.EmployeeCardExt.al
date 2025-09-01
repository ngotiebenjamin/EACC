pageextension 52203425 "Employee Card Ext" extends "Employee Card"
{
    PromotedActionCategories = 'New,Process,Report,Employee,Navigate,Request Approval,Workflow,Attachments';
    // DeleteAllowed = false;
    layout
    {
        //Add changes to page layout here
        modify("Salespers./Purch. Code")
        {
            Visible = false;
        }
        modify("Social Security No.")
        {
            Visible = false;
        }
        modify(Personal)
        {
            Visible = false;
        }
        modify("Statistics Group Code")
        {
            Visible = false;
        }
        modify("Resource No.")
        {
            Visible = false;
        }


        modify("E-Mail")
        {
            //Editable = false;
            ApplicationArea = all;
            ShowMandatory = true;
        }
        modify("Company E-Mail")
        {
            //Editable = false;
            ApplicationArea = all;
            ShowMandatory = true;
        }
        modify(Pager)
        {
            Visible = false;
        }
        modify("Application Method")
        {
            Visible = false;
        }
        // modify("No.")
        // {
        //     // Editable = false;
        // }
        addafter("Salespers./Purch. Code")
        {
            field("Serving Notice"; Rec."Serving Notice")
            {
                ApplicationArea = all;
            }
        }
        addafter("No.")
        {
            field(Title; Rec.Title)
            {
                ApplicationArea = all;
            }
        }
        addafter("Last Name")
        {
            field("Full Name"; Rec."Full Name")
            {
                ApplicationArea = all;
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
                ShowMandatory = true;
            }
            field("Passport Number"; Rec."Passport Number")
            {
                Applicationarea = all;
            }
            field("Medical Card"; Rec."Medical Card")
            {
                ApplicationArea = All;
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
                Visible = false;
            }
            field("Health Conditions"; Rec."Health Conditions")
            {
                Applicationarea = all;
                Visible = false;
            }
        }

        addafter("Address & Contact")
        {
            group("Important Dates")
            {
                field(Age; Rec.Age)
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Service Period"; Rec."Service Period")
                {
                    ApplicationArea = all;
                    editable = false;
                }
                field("Probation Period"; Rec."Probation Period")
                {
                    ApplicationArea = all;
                }
                field("Period To Retirement"; Rec."Period To Retirement")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Contract Start Date"; Rec."Contract Start Date")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Contract End Date"; Rec."Contract End Date")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Date of joining Medical Scheme"; Rec."Date of joining Medical Scheme")
                {
                    ApplicationArea = all;

                }
                field("Date of Increment"; Rec."Date of Increment")
                {
                    ApplicationArea = all;
                }
            }

        }
        addafter("Important Dates")
        {
            group("Job Details")
            {
                field("EmploymentDate"; Rec."Employment Date")
                {
                    Applicationarea = all;
                    ShowMandatory = true;

                }
                field("Posting Group"; Rec."Employee Posting Group")
                {
                    Applicationarea = all;
                    Caption = 'Employee Category';
                    ShowMandatory = true;
                }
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
                    Applicationarea = all;
                    Editable = false;
                }

                field("Job Description"; Rec."Job Description")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field(Designation; Rec.Designation)
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field(Position; Rec.Position)
                {
                    ApplicationArea = All;
                }
                field("Position Name"; Rec."Position Name")
                {
                    ApplicationArea = All;
                }
                field("Nature Of Employment"; Rec."Nature Of Employment")
                {
                    Applicationarea = all;
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Dont Pay Gratuity"; Rec."Dont Pay Gratuity")
                {
                    Visible = (Rec."Nature Of Employment" <> Rec."Nature Of Employment"::Permanent);
                    Applicationarea = all;
                    Caption = 'Gratuity Payable';
                }
                field("Parent Employer Basic Pay"; Rec."Parent Employer Basic Pay")
                {
                    Visible = (Rec."Nature Of Employment" = Rec."Nature Of Employment"::Secondary);
                    Applicationarea = all;
                    Caption = 'Parent Employer Basic Pay';
                }
                field("Global Dimension 6 Code"; Rec."Global Dimension 6 Code")
                {
                    Visible = false;
                    ShowCaption = true;
                    Applicationarea = all;
                    Caption = 'Payroll Type';
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;

                }
                field("Directorate Name"; Rec."Directorate Name")
                {
                    Applicationarea = all;
                    Editable = false;

                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Applicationarea = all;

                }
                field("Department Name"; Rec."Department Name")
                {
                    Applicationarea = all;
                    Editable = false;

                }
                field("Global Dimension 3 Code"; Rec."Global Dimension 3 Code")
                {
                    Applicationarea = all;
                    // Visible = false;
                }
                field("Division Name"; Rec."Division Name")
                {
                    Applicationarea = all;
                    Editable = false;
                    // Visible = false;
                }
                field(ShortcutDimCode3; ShortcutDimCode[3])
                {
                    ApplicationArea = Dimensions;
                    CaptionClass = '1,2,3';
                    TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3),
                                                                                  "Dimension Value Type" = const(Standard),
                                                                                  Blocked = const(false));
                    Visible = false;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(3, ShortcutDimCode[3]);
                    end;
                }
                field(Station; Rec.Station)
                {
                    Applicationarea = all;
                    Caption = 'Station';

                }
                field("Global Dimension 4 Code"; Rec."Global Dimension 4 Code")
                {
                    Applicationarea = all;
                    ShowCaption = true;
                    Visible = false;

                }
                field("Unit Name"; Rec."Unit Name")
                {
                    Applicationarea = all;
                    Editable = false;
                    Visible = false;

                }
                field("Global Dimension 5 Code"; Rec."Global Dimension 5 Code")
                {
                    Applicationarea = all;
                    ShowCaption = true;
                    Caption = 'Location';
                    Visible = false;
                }
                field("Type of Employee"; Rec."Type of Employee")
                {
                    Applicationarea = all;

                }
                field("Probation Status"; Rec."Probation Status")
                {
                    Applicationarea = all;

                }
                field("End of Probation Period"; Rec."End of Probation Period")
                {
                    Applicationarea = all;

                }
                field("Probation Period Extended"; Rec."Probation Period Extended")
                {
                    Applicationarea = all;
                    Editable = false;

                }
                field("New Probation Period End Date"; Rec."New Probation Period End Date")
                {
                    Applicationarea = all;
                    Editable = false;

                }
                field("Reasons For Extension"; Rec."Reasons For Extension")
                {
                    Applicationarea = all;
                    Editable = false;

                }
                field("Probation Extended By"; Rec."Probation Extended By")
                {
                    Applicationarea = all;
                    Editable = false;

                }
                field("Notice Period"; Rec."Notice Period")
                {
                    Applicationarea = all;

                }
                field("Manager No."; Rec."Manager No.")
                {
                    Applicationarea = all;
                    Caption = 'Supervisor One';

                }
                field("Supervisor One Name"; Rec."Supervisor One Name")
                {
                    Applicationarea = all;
                    Editable = false;

                }
                field("Supervisor Two"; Rec."Supervisor Two")
                {
                    Applicationarea = all;

                }
                field("Supervisor[2] Name"; Rec."Supervisor[2] Name")
                {
                    Applicationarea = all;
                    Editable = false;

                }

                field("Long Term"; Rec."Long Term")
                {
                    Applicationarea = all;

                }
                field("Suspend Leave Application"; Rec."Suspend Leave Application")
                {
                    Applicationarea = all;

                }
                field("Under Disciplinary"; Rec."Under Disciplinary")
                {
                    Applicationarea = all;

                }
                field(Disabled; Rec.Disabled)
                {
                    Applicationarea = all;
                    trigger OnValidate()
                    Begin
                        DisabledEditable := Rec.Disabled;
                        CurrPage.Update();
                    End;

                }
                field("Describe Disability"; Rec."Describe Disability")
                {
                    Editable = DisabledEditable;
                    Applicationarea = all;

                }
                field("Exemption Certificate Number"; Rec."Exemption Certificate Number")
                {
                    Applicationarea = all;
                    Editable = DisabledEditable;

                }
                field("Exemption Cert Expiry Date"; Rec."Exemption Cert Expiry Date")
                {
                    Applicationarea = all;
                    Editable = DisabledEditable;

                }

                field("Disability Id"; Rec."Disability Id")
                {
                    ApplicationArea = all;
                    Visible = false;
                    Editable = DisabledEditable;
                }
                field("Covered Medically"; Rec."Covered Medically")
                {
                    Applicationarea = all;
                    Editable = false;

                }
                field("Inpatient Ward Entitlement"; Rec."Inpatient Ward Entitlement")
                {
                    Applicationarea = all;

                }
                field("Employee Status"; Rec."Employee Status")
                {
                    Applicationarea = all;

                }
            }
        }
        modify(iban)
        {
            Visible = false;
        }
        modify("SWIFT Code")
        {
            Visible = false;
        }
        modify("Bank Branch No.")
        {
            Visible = false;
        }

        addafter(IBAN)
        {
            field("Payment Methods"; Rec."Payment Methods")
            {
                Applicationarea = all;

            }
            field(Currency; Rec.Currency)
            {
                Applicationarea = all;
                Visible = false;

            }
            field("KRA Number"; Rec."KRA Number")
            {
                Applicationarea = all;
                ShowMandatory = true;

            }
            field("SHIF Number"; Rec."SHIF Number")
            {
                Applicationarea = all;
                ShowMandatory = true;
            }
            field("NSSF Number"; Rec."NSSF Number")
            {
                Applicationarea = all;
                ShowMandatory = true;

            }
            field("Bank Code"; Rec."Bank Code")
            {
                Applicationarea = all;

            }
            field("Bank Name"; Rec."Bank Name")
            {
                Applicationarea = all;
                Editable = false;

            }
            field("Branch Code"; Rec."Branch Code")
            {
                ApplicationArea = all;
            }
            field("Branch Name"; Rec."Branch Name")
            {
                Applicationarea = all;
            }

        }
        moveafter("Bank Name"; "Bank Branch No.")
        moveafter("Branch Name"; "Bank Account No.")
        moveafter("NSSF Number"; "Employee Posting Group")
        moveafter("Payroll Grade"; "Job Title")
        moveafter(Age; "Employment Date")
        moveafter("Employment Date"; "Birth Date")
        moveafter("E-Mail"; "Company E-Mail")
        // modify(Extension)
        // {
        //     Visible = false;
        // }
        // modify(ShowMap)
        // {
        //     Visible = false;
        // }
        // modify("Alt. Address Code")
        // {
        //     Visible = false;
        // }
        // modify("Alt. Address End Date")
        // {
        //     Visible = false;
        // }
        // modify("Alt. Address Start Date")
        // {
        //     Visible = false;
        // }
        // modify("Address 2")
        // {
        //     Visible = false;
        // }

        // modify("Salespers./Purch. Code")
        // {
        //     Visible = false;
        // }
        // modify(Status)
        // {
        //     Visible = false;
        // }
        // modify("Resource No.")
        // {
        //     Visible = false;
        // }
        // modify("Phone No.2")
        // {
        //     Visible = false;
        // }
        // modify("Search Name")
        // {
        //     Visible = false;
        // }

        // modify(Personal)
        // {
        //     Visible = false;
        // }
        // modify("Cause of Inactivity Code")
        // {
        //     Visible = false;
        // }
        // modify("Termination Date")
        // {
        //     Visible = false;
        // }
        // modify("Grounds for Term. Code")
        // {
        //     Visible = false;
        // }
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
        // modify("&Confidential Information") { Visible = false; }
        // modify("Co&nfidential Info. Overview") { Visible = false; }
        addbefore(AlternativeAddresses)
        {
            action("Exit Card")
            {
                ApplicationArea = All;
                Image = ContractPayment;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = Rec."Employee Status" = Rec."Employee Status"::Inactive;
                RunObject = Page "Employee Exit Card";
                RunPageLink = "Employee No" = FIELD("No."), Status = const(Approved);
            }
            action("Import Data")
            {
                ApplicationArea = all;
                Image = Import;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    InStream: InStream;
                    SheetName: Text;
                    RowNo, MaxRowNo : integer;
                    EmpCode: Code[20];
                    DimCode1: Code[20];
                    DimCode2: Code[20];
                    DimCode3: Code[20];
                    EmpRec: Record Employee;
                    FromFile, FileName, UploadExcelMsg, NoFileFoundMsg : Text;
                    FileMgt: Codeunit "File Management";
                begin
                    //Upload the file
                    UploadIntoStream(UploadExcelMsg, '', '', FromFile, InStream);
                    if FromFile <> '' then begin
                        FileName := FileMgt.GetFileName(FromFile);
                        SheetName := ExcelBuf.SelectSheetsNameStream(InStream);
                    end else
                        Error(NoFileFoundMsg);

                    ExcelBuf.Reset();
                    ExcelBuf.DeleteAll();
                    ExcelBuf.OpenBookStream(InStream, SheetName);
                    ExcelBuf.ReadSheet();

                    if ExcelBuf.FindLast() then begin
                        MaxRowNo := ExcelBuf."Row No.";
                    end;

                    for RowNo := 2 to MaxRowNo do begin
                        EmpCode := GetValueAtCell(RowNo, 1);
                        DimCode1 := GetValueAtCell(RowNo, 2);
                        DimCode2 := GetValueAtCell(RowNo, 3);
                        DimCode3 := GetValueAtCell(RowNo, 4);
                        EmpRec.Reset();
                        EmpRec.SetRange("No.", EmpCode);
                        if EmpRec.FindFirst() then begin
                            // EmpRec."Global Dimension 1 Code" := DimCode1;
                            // EmpRec.Validate("Global Dimension 1 Code");
                            // EmpRec."Global Dimension 2 Code" := DimCode2;
                            // EmpRec.Validate("Global Dimension 2 Code");
                            EmpRec."Global Dimension 3 Code" := DimCode3;
                            EmpRec.Validate("Global Dimension 3 Code");
                            // EmpRec.ValidateShortcutDimCode(3, DimCode3);
                            EmpRec.Modify();
                        end;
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
            action("Work Permits")
            {
                ApplicationArea = all;
                Caption = 'Work Permits';
                Image = BulletList;
                RunObject = Page "Employee Work Permits";
                RunPageLink = "Employee No" = FIELD("No.");
                ToolTip = 'Open the list of work permits that are resgistered to the employee.';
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
            action("Employee Certifications")
            {
                ApplicationArea = all;
                Image = Translations;
                RunObject = Page "Employee Certifications";
                RunPageLink = "Employee No." = FIELD("No.");
            }
            action("Referees")
            {
                ApplicationArea = all;
                Image = ReferenceData;
                RunObject = Page "Employee Referees";
                RunPageLink = "Employee No" = FIELD("No.");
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
                    LeaveTypes.SetRange("Special Categorization", LeaveTypes."Special Categorization"::Sick);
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
            action("Leave Statement")
            {
                ApplicationArea = All;
                Image = "Report";
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Employee: Record Employee;
                begin
                    Employee.Reset();
                    Employee.SetRange("No.", Rec."No.");
                    if Employee.FindSet() then
                        REPORT.Run(Report::"Leave Statement", true, false, Employee);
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
                        Evaluate(Rec."Probation Extended By", ProbationExtension.IanGetExtensionPeriod());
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
                        Rec."Probation Status" := Rec."Probation Status"::Confirmed;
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
            action("Employee Depandants")
            {
                ApplicationArea = All;
                Image = "Report";
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;
                RunObject = Page "Employee Depandants";
                RunPageLink = "Employee No." = field("No.");

            }
        }
        addafter(Attachments)
        {
            action("Send Approval Request")
            {
                ApplicationArea = All;
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Category6;
                PromotedIsBig = true;
                Visible = SendApprovalVisible;
                trigger OnAction()
                begin
                    Rec.Testfield("Employee Status", Rec."Employee Status"::New);
                    if not Confirm('Are you sure you want to send it for approval?') then
                        exit else begin
                        ApprovalsMgmt.OnSendEmployeeForApproval(Rec);
                        CurrPage.Close();
                        CurrPage.Close();
                    end;
                end;
            }
            action("Cancel Approval Request")
            {
                ApplicationArea = all;
                Image = CancelApprovalRequest;
                Promoted = true;
                PromotedCategory = Category6;
                PromotedIsBig = true;
                Visible = CancelApprovalVisible;
                trigger OnAction()
                begin
                    Rec.Testfield("Employee Status", Rec."Employee Status"::"Pending Approval");
                    if not Confirm('Are you sure you want to cancel approval request?') then
                        exit else begin
                        ApprovalsMgmt.OnCancelEmployeeApprovalRequest(Rec);
                        CurrPage.Close();
                        CurrPage.Close();
                    end;
                end;
            }
            group(Approval)
            {
                Caption = 'Approval';
                action(Approve)
                {
                    ApplicationArea = all;
                    Caption = 'Approve';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    ToolTip = 'Approve the requested changes.';
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        Text001: Label 'You are about to approve the document, Do you wish to continue';
                        Text002: Label 'You have approved the document';
                    begin
                        if Confirm(Text001, false) = true then begin
                            ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RecordId);
                            Message(Text002);
                            CurrPage.Close();
                        end else
                            exit;
                    end;
                }
                action(Reject)
                {
                    ApplicationArea = all;
                    Caption = 'Reject';
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    ToolTip = 'Reject the requested changes.';
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        ApprovalMgmt_Ext: Codeunit "Approvals Mgmt. Ext";
                        Text001: Label 'You are about to Reject the document, Do you wish to continue';
                        Text002: Label 'You have rejected the document';
                    begin
                        if Confirm(Text001, false) = true then begin
                            ApprovalMgmt_Ext.CheckCommentBeforeRejecting(Rec.RecordId, Rec."No.");
                            ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RecordId);
                            Message(Text002);
                            CurrPage.Close();
                        end else
                            exit;
                    end;
                }
                action(Delegate)
                {
                    ApplicationArea = all;
                    Caption = 'Delegate';
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedOnly = true;
                    ToolTip = 'Delegate the requested changes to the substitute approver.';
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        Text001: Label 'You are about to Delegate the document, Do you wish to continue';
                        Text002: Label 'You have delegated the document';
                    begin
                        if Confirm(Text001, false) = true then begin
                            ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RecordId);
                            Message(Text002);
                            CurrPage.Close();
                        end else
                            exit;
                    end;
                }
                action(Comment)
                {
                    ApplicationArea = all;
                    Caption = 'Comments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedOnly = true;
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

    var
        ExcelBuf: Record "Excel Buffer" temporary;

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
        EmployeeTypeOption := StrMenu(Text0002, 1, 'Which Type do you wish to create?');
        Case EmployeeTypeOption of
            1:
                Rec."Type of Employee" := Rec."Type of Employee"::Permanent;
            2:
                Rec."Type of Employee" := Rec."Type of Employee"::Contract;
            3:
                Rec."Type of Employee" := Rec."Type of Employee"::Secondment;
            4:
                Rec."Type of Employee" := Rec."Type of Employee"::Seconded;
            5:
                Rec."Type of Employee" := Rec."Type of Employee"::Intern;
            6:
                Rec."Type of Employee" := Rec."Type of Employee"::Casual;
            7:
                Rec."Type of Employee" := Rec."Type of Employee"::"Short Term";
            else
                Message('You have not selected any option, Please try again');
                CurrPage.Close();
                exit;
        end;

        Rec."Employee Status" := Rec."Employee Status"::New;
    end;

    trigger OnOpenPage()
    begin
        SetNoFieldVisible;
        ControlAppearance;
        SetControlAppearance;
        SetDimensionsVisibility();
    end;

    local procedure GetValueAtCell(RowNo: Integer; ColNo: Integer): Text
    begin
        ExcelBuf.Reset();
        If ExcelBuf.Get(RowNo, ColNo) then
            exit(ExcelBuf."Cell Value as Text")
        else
            exit('');
    end;

    local procedure SetNoFieldVisible()
    var
        DocumentNoVisibility: Codeunit DocumentNoVisibility;
    begin
        ActiveSession.Reset();
        ActiveSession.SETRANGE("User ID", USERID);
        ActiveSession.SETRANGE("Client Type", ActiveSession."Client Type"::"Web Service");
        if not ActiveSession.FindFirst() then begin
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
                    if Rec.Disabled then
                        Rec."Period To Retirement" := HRDates.DetermineAge(Today, CalcDate(HumanResSetup."PWD Retirement Age", Rec."Birth Date"))
                    else
                        Rec."Period To Retirement" := HRDates.DetermineAge(Today, CalcDate(HumanResSetup."Retirement Age", Rec."Birth Date"));
                if Rec."Employment Date" <> 0D then
                    Rec."Service Period" := HRDates.DetermineAge(Rec."Employment Date", Today);
                //Rec.Modify(true);
            end;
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

        ActiveSession.Reset();
        ActiveSession.SETRANGE("User ID", USERID);
        ActiveSession.SETRANGE("Client Type", ActiveSession."Client Type"::"Web Service");
        if not ActiveSession.FindFirst() then begin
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
    end;

    var
        ShortcutDimCode: array[8] of Code[20];
        ActiveSession: Record "Active Session";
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
        GeneratedExitNo: Code[10];
        EmployeeTypeOption: Integer;
        Text0002: Label 'Permanent,Contract,Secondnment,Attachment,Intern,Casual,Short Term';

        DisabledVisible: boolean;
        NoSeriesManagement: Codeunit "No. Series";
        DimVisible1: Boolean;
        DimVisible2: Boolean;
        DimVisible3: Boolean;
        DimVisible4: Boolean;
        DimVisible5: Boolean;
        DimVisible6: Boolean;
        DimVisible7: Boolean;
        DimVisible8: Boolean;

    local procedure SetDimensionsVisibility()
    var
        DimMgt: Codeunit DimensionManagement;
    begin
        DimVisible1 := false;
        DimVisible2 := false;
        DimVisible3 := false;
        DimVisible4 := false;
        DimVisible5 := false;
        DimVisible6 := false;
        DimVisible7 := false;
        DimVisible8 := false;

        DimMgt.UseShortcutDims(
          DimVisible1, DimVisible2, DimVisible3, DimVisible4, DimVisible5, DimVisible6, DimVisible7, DimVisible8);

        Clear(DimMgt);
    end;

}