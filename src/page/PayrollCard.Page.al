page 52203760 "Payroll Card"
{
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = true;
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
                Editable = false;
                field("No."; Rec."No.")
                {
                    Applicationarea = all;
                }
                field("First Name"; Rec."First Name")
                {
                    Applicationarea = all;
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    Applicationarea = all;
                }
                field("Last Name"; Rec."Last Name")
                {
                    Applicationarea = all;
                }
                field("Full Name"; Rec."Full Name")
                {
                    Applicationarea = all;
                }
                field("National ID"; Rec."National ID")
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
                field("KRA Number"; Rec."KRA Number")
                {
                    Applicationarea = all;
                }
                field(Disabled; Rec.Disabled)
                {
                    Applicationarea = all;
                }
                field("Describe Disability"; Rec."Describe Disability")
                {
                    Applicationarea = all;
                }
                field("Suspend Pay"; Rec."Suspend Pay")
                {
                    Applicationarea = all;
                }
                field("Employment Date"; Rec."Employment Date")
                {
                    Applicationarea = all;
                }
                field("Date of Leaving"; Rec."Date of Leaving")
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
                field("Payroll Type"; Rec."Global Dimension 6 Code")
                {
                    Applicationarea = all;
                }
                field("Employee Posting Group"; Rec."Employee Posting Group")
                {
                    Applicationarea = all;
                }
                field(Grade; Rec.Grade)
                {
                    Applicationarea = all;
                }
                field(Pointer; Rec.Pointer)
                {
                    Applicationarea = all;
                }
                field("Payroll Scale"; Rec."Payroll Scale")
                {
                    Applicationarea = all;
                }
                field("Nature Of Employment"; Rec."Nature Of Employment")
                {
                    Applicationarea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Applicationarea = all;
                }
                field("Payment Methods"; Rec."Payment Methods")
                {
                    Applicationarea = all;
                }
                field("Bank Account No."; Rec."Bank Account No.")
                {
                    Applicationarea = all;
                }
                field("Bank Branch No."; Rec."Bank Branch No.")
                {
                    Applicationarea = all;
                }
            }
            group(Control33)
            {
                ShowCaption = false;
                field("Percentage To Hold"; Rec."Percentage To Hold")
                {
                    Applicationarea = all;
                }
                field("Reason For Pay Suspension"; Rec."Reason For Pay Suspension")
                {
                    Applicationarea = all;
                }
                field("Flout 1/3 Rule"; Rec."Flout 1/3 Rule")
                {
                    Applicationarea = all;
                }
                field("Dont Pay Gratuity"; Rec."Dont Pay Gratuity")
                {
                    Applicationarea = all;
                }
            }
            part(Control18; "Employee Salary Card")
            {
                ApplicationArea = all;
                SubPageLink = "Employee Code" = FIELD("No.");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
        }
    }
}

