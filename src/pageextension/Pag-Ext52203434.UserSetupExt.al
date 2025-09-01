pageextension 52203434 "User Setup Ext" extends "User Setup"
{
    layout
    {
        addafter("User ID")
        {
            field("Employee No."; Rec."Employee No.")
            {
                ApplicationArea = All;
            }
        }
        addafter(Email)
        {
            field("Is Payroll Admin";Rec."Is Payroll Admin")
            {
                ApplicationArea = All;
            }
            field("Is HR Admin"; Rec."Is HR Admin")
            {
                Applicationarea = all;
            }
            field("Notify on Contract Renewal"; Rec."Notify on Contract Renewal")
            {
                Applicationarea = all;
            }
            field("Employment notification"; Rec."Employment notification")
            {
                Applicationarea = all;
            }
            field("Job Req Notification"; Rec."Job Req Notification")
            {
                Applicationarea = all;
            }
            field("Work Permit Expiry"; Rec."Work Permit Expiry")
            {
                Applicationarea = all;
            }
            field("Head of Division"; Rec."Head of Division")
            {
                ApplicationArea = all;
            }
            field("Contract Management"; Rec."Contract Management")
            {
                Applicationarea = all;
            }
            field("Perfomance Management"; Rec."Perfomance Management")
            {
                Applicationarea = all;
            }
            field("Retirement Notification"; Rec."Retirement Notification")
            {
                Applicationarea = all;
            }
            field("Clearance Notification"; Rec."Clearance Notification")
            {
                Applicationarea = all;
            }
            field(Substitute; Rec.Substitute)
            {
                Applicationarea = all;
            }
            field("View Power PI"; Rec."View Power PI")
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
            field("Head of Department"; Rec."Head of Department")
            {
                Applicationarea = all;
            }
            field("Head of Section"; Rec."Head of Section")
            {
                Applicationarea = all;
            }
            field("Supervisor Id"; Rec."Supervisor Id")
            {
                Applicationarea = all;
            }
            field("User Signature"; Rec."User Signature")
            {
                Applicationarea = all;
            }
            field("Does Payment Voucher"; Rec."Does Payment Voucher")
            {
                Applicationarea = all;
            }
            field("Global Dimension 3 Code"; Rec."Global Dimension 3 Code")
            {
                Applicationarea = all;
            }
            field("Apply Leave Later Dater"; Rec."Apply Leave Later Dater")
            {
                Applicationarea = all;
            }
            field("Finance Admin"; Rec."Finance Admin")
            {
                Applicationarea = all;
            }
            field("Multiple LogIns Allowed?"; Rec."Multiple LogIns Allowed?")
            {
                Applicationarea = all;
            }
            field("Number Of Sessions"; Rec."Number Of Sessions")
            {
                Applicationarea = all;
            }
            field("Allow LogIn From"; Rec."Allow LogIn From")
            {
                Applicationarea = all;
            }
            field("Allow LogIn To"; Rec."Allow LogIn To")
            {
                Applicationarea = all;
            }
            field("Allow Time Restriction"; Rec."Allow Time Restriction")
            {
                Applicationarea = all;
            }
            field("Petty Cash Manager"; Rec."Petty Cash Manager")
            {
                Applicationarea = all;
            }
            field("Petty Cash Book"; Rec."Petty Cash Book")
            {
                Applicationarea = all;
            }
            field("Payroll Notification"; Rec."Payroll Notification")
            {
                Applicationarea = all;
            }
        }
    }
}

