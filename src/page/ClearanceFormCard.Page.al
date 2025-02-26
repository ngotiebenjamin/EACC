page 52203469 "Clearance Form Card"
{
    DeleteAllowed = true;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Exit Clearance Form";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Form No"; Rec."Form No")
                {
                    Applicationarea = all;
                }
                field("Exit No"; Rec."Exit No")
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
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
                field(Location; Rec.Location)
                {
                    Applicationarea = all;
                }
                field("Action ID"; Rec."Action ID")
                {
                    Applicationarea = all;
                }
                field("Ict Unpaid"; Rec."Ict Unpaid")
                {
                    Applicationarea = all;
                }
                field("Library Unpaid"; Rec."Library Unpaid")
                {
                    Applicationarea = all;
                }
                field("Lab Unpaid"; Rec."Lab Unpaid")
                {
                    Applicationarea = all;
                }
                field("Security Uncleared Item"; Rec."Security Uncleared Item")
                {
                    Applicationarea = all;
                }
                field("Payroll Uncleared Items"; Rec."Payroll Uncleared Items")
                {
                    Applicationarea = all;
                }
                field("Personal Account Uncleared"; Rec."Personal Account Uncleared")
                {
                    Applicationarea = all;
                }
                field("Archives Uncleared Items"; Rec."Archives Uncleared Items")
                {
                    Applicationarea = all;
                }
                field("HOD Comments"; Rec."HOD Comments")
                {
                    Applicationarea = all;
                }
                field("ED Comments"; Rec."ED Comments")
                {
                    Applicationarea = all;
                }
                field("HR Comments"; Rec."HR Comments")
                {
                    Applicationarea = all;
                }
                field("Date of Exit"; Rec."Date of Exit")
                {
                    Applicationarea = all;
                }
                field("Contract End Date"; Rec."Contract End Date")
                {
                    Applicationarea = all;
                }
                field("Line Manager"; Rec."Line Manager")
                {
                    Applicationarea = all;
                }
                field("Overview Manager"; Rec."Overview Manager")
                {
                    Applicationarea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Applicationarea = all;
                }
            }
            part(Control11; "Library Clearance Lines")
            {
                Editable = IsPageEditable;
                Applicationarea = all;
                SubPageLink = "Exit no" = FIELD("Exit No"),
                              "Employee no" = FIELD("Employee No");
            }
            part(Control12; "Lab Clearance Lines")
            {
                Editable = IsPageEditable;
                Applicationarea = all;
                SubPageLink = "Employee no" = FIELD("Employee No"),
                              "Exit no" = FIELD("Exit No");
            }
            part(Control13; "ICT Clearance Lines")
            {
                Editable = IsPageEditable;
                Applicationarea = all;
                SubPageLink = "Exit no" = FIELD("Exit No"),
                              "Employee no" = FIELD("Employee No");
            }
            part(Control14; "Store CLearance Form")
            {
                Editable = IsPageEditable;
                Applicationarea = all;
                SubPageLink = "Employee no" = FIELD("Employee No"),
                              "Exit no" = FIELD("Exit No");
            }
            part(Control15; "Assigned Assets Clearance")
            {
                Editable = IsPageEditable;
                Applicationarea = all;
                SubPageLink = "Employee No." = FIELD("Employee No"),
                              "Exit no" = FIELD("Exit No");
            }
            part(Control25; "Security Clearance Form")
            {
                Editable = IsPageEditable;
                Applicationarea = all;
                SubPageLink = "Form No" = FIELD("Form No");
            }
            part(Control26; "Training Clearance Form")
            {
                Editable = IsPageEditable;
                Applicationarea = all;
                SubPageLink = "Form No" = FIELD("Form No");
            }
            part(Control27; "Payroll Clearance Form")
            {
                Editable = IsPageEditable;
                Applicationarea = all;
                SubPageLink = "Form No" = FIELD("Form No");
            }
            part(Control28; "Personal Account Clearance")
            {
                Editable = IsPageEditable;
                Applicationarea = all;
                SubPageLink = "Form No" = FIELD("Form No");
            }
            part(Control29; "Archives Clearance Form")
            {
                Editable = IsPageEditable;
                Applicationarea = all;
                SubPageLink = "Employee no" = FIELD("Employee No");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("Send ")
            {
                action("Send To store")
                {
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if not Confirm('Are you sure you want to send it to store?') then
                            exit;

                        EmployeeExitManagement.IanSendToStoreForClearance(Rec."Exit No", Rec."Form No", true, '');
                    end;
                }
                action("Send To Lab")
                {
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if not Confirm('Are you sure you want to send it to Lab?') then
                            exit;

                        EmployeeExitManagement.IanSendToLabForClearance(Rec."Exit No", Rec."Form No", true, '');
                    end;
                }
                action("Send To Library")
                {
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if not Confirm('Are you sure you want to send it to Libary?') then
                            exit;

                        EmployeeExitManagement.IanSendToLibraryForClearance(Rec."Exit No", Rec."Form No", true, '');
                    end;
                }
                action("Send To Archives")
                {
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if not Confirm('Are you sure you want to send it to Archives?') then
                            exit;

                        EmployeeExitManagement.IanSendToArchiveForClearance(Rec."Exit No", Rec."Form No", true, '');
                    end;
                }
                action("Send To Training")
                {
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if not Confirm('Are you sure you want to send it to Training?') then
                            exit;

                        EmployeeExitManagement.IanSendToTrainingForClearance(Rec."Exit No", Rec."Form No", true, '');
                    end;
                }
                action("Send To Payroll")
                {
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if not Confirm('Are you sure you want to send it to payroll?') then
                            exit;

                        EmployeeExitManagement.IanSendToPayrollForClearance(Rec."Exit No", Rec."Form No", true, '');
                    end;
                }
                action("Send To Security")
                {
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if not Confirm('Are you sure you want to send it to Libary?') then
                            exit;

                        EmployeeExitManagement.IanSendToSecurityForClearance(Rec."Exit No", Rec."Form No", true, '');
                    end;
                }
                action("Send To ICT")
                {
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if not Confirm('Are you sure you want to send it to Archives?') then
                            exit;

                        EmployeeExitManagement.IanSendToICTForClearance(Rec."Exit No", Rec."Form No", true, '');
                    end;
                }
                action("Send To Health & Safety")
                {
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if not Confirm('Are you sure you want to send it to health&Safety?') then
                            exit;

                        //EmployeeExitManagement.iansendtoh("Exit No","Form No",TRUE,'');
                    end;
                }
                action("Send To Personal Account")
                {
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if not Confirm('Are you sure you want to send it to persona account?') then
                            exit;

                        EmployeeExitManagement.IanSendToPersonalAccountForClearance(Rec."Exit No", Rec."Form No", true, '');
                    end;
                }
                action("Send To Human Resources")
                {
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if not Confirm('Are you sure you want to send it to Hr?') then
                            exit;

                        EmployeeExitManagement.IanSendToHRForClearance(Rec."Exit No", Rec."Form No", true, '');
                    end;
                }
                action(Clear)
                {
                    Image = ClearLog;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if not Confirm('Are you sure you want to clear the employee?') then
                            exit;

                        EmployeeExitManagement.IanClearSection(Rec."Exit No", Rec."Form No", true, '');
                    end;
                }
                action("Clearance Status")
                {
                    Image = Status;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Clearance Status";
                    RunPageLink = "Exit No" = FIELD("Exit No");
                }
                action(Nullify)
                {
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.TestField(Status, Rec.Status::Active);
                        if not Confirm('Are you sure you want to nullify') then
                            exit;

                        Rec.Status := Rec.Status::Nullified;
                        if Rec.Modify then
                            Message('Successfully nullified');
                    end;
                }
                action(Restore)
                {
                    Image = Restore;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.TestField(Status, Rec.Status::Nullified);
                        if not Confirm('Are you sure you want to Restore') then
                            exit;

                        Rec.Status := Rec.Status::Active;
                        if Rec.Modify then
                            Message('Successfully restored');
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        IanSetControlAppearance;
    end;

    var
        EmployeeExitManagement: Codeunit "Employee Exit Management";
        IanSoftFactory: Codeunit IanSoftFactory;
        IsPageEditable: Boolean;

    local procedure IanSetControlAppearance()
    begin
        if IanSoftFactory.IanIsWebServiceUser(UserId) then
            IsPageEditable := true
        else
            IsPageEditable := false;
    end;
}

