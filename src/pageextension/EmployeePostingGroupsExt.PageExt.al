pageextension 52203427 "Employee Posting Groups Ext" extends "Employee Posting Groups"
{
    PromotedActionCategories = 'New,Process,Report,Employee,Navigate,Request Approval,Workflow,Attachments';

    layout
    {
        // Add changes to page layout here
        addafter("Payables Account")
        {
             field("Salary Account"; Rec."Salary Account")
            {
                ApplicationArea = All;
            }
            field("Income Tax Account"; Rec."Income Tax Account")
            {
                ApplicationArea = All;
            }
            field("Net Salary Payable"; Rec."Net Salary Payable")
            {
                ApplicationArea = All;
            }
            field("NSSF Employer Account"; Rec."NSSF Employer Account")
            {
                ApplicationArea = All;
            }
            field("Pension Employer Acc"; Rec."Pension Employer Acc")
            {
                ApplicationArea = All;
            }
            field("Gratuity Account"; Rec."Gratuity Account")
            {
                ApplicationArea = All;
            }
            field("National Housing Fund"; Rec."National Housing Fund")
            {
                ApplicationArea = All;
            }
            field("NSSF Employee"; Rec."NSSF Employee")
            {
                ApplicationArea = All;
            }
            field("SHIF Account"; Rec."SHIF Account")
            {
                ApplicationArea = All;
            }
            field("Nature Of Employment"; Rec."Nature Of Employment")
            {
                ApplicationArea = All;
            }
        }
    }
}
