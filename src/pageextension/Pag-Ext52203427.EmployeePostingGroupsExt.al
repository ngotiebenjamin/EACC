pageextension 52203427 "Employee Posting Groups Ext" extends "Employee Posting Groups"
{
    PromotedActionCategories = 'New,Process,Report,Employee,Navigate,Request Approval,Workflow,Attachments';

    layout
    {
        addafter(Code)
        {
            field(Description;Rec.Description)
            {
                ApplicationArea = All;
            }
        }
        // Add changes to page layout here
        addafter("Payables Account")
        {

             field("Salary Account"; Rec."Salary Account")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("Income Tax Account"; Rec."Income Tax Account")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("Net Salary Payable"; Rec."Net Salary Payable")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("NSSF Employer Account"; Rec."NSSF Employer Account")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("Pension Employer Acc"; Rec."Pension Employer Acc")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("Gratuity Account"; Rec."Gratuity Account")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("National Housing Fund"; Rec."National Housing Fund")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("NSSF Employee"; Rec."NSSF Employee")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("SHIF Account"; Rec."SHIF Account")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("Nature Of Employment"; Rec."Nature Of Employment")
            {
                ApplicationArea = All;
            }
        }
    }
}
