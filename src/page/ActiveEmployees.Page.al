page 52203427 "Active Employees"
{
    Caption = 'Active Employees';
    PageType = listPart;
    Applicationarea = all;
    SourceTable = Employee;
    SourceTableView = where("Employee Status" = const(Active));

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the customer numbers that are displayed in the My Customer Cue on the Role Center.';
                    Width = 4;
                }
                field("Full Name"; Rec."Full Name")
                {
                    ApplicationArea = all;
                    Caption = 'Name';
                    DrillDown = false;
                    Lookup = false;
                    ToolTip = 'Specifies the name of the customer.';
                    Width = 20;
                }
                field("Job Description"; Rec."Job Description") { ApplicationArea = all; Caption = 'Job Title'; }
                field("Department Name"; Rec."Department Name")
                {
                    ApplicationArea = all;
                    Caption = 'Department';
                    DrillDown = false;
                    Lookup = false;
                    ToolTip = 'Specifies the Department of the employee';
                    Width = 8;
                }
                field("Annual Leave Balance"; Rec."Annual Leave Balance")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the Annual Leave Balance.';

                    trigger OnDrillDown()
                    begin
                        Customer.OpenCustomerLedgerEntries(false);
                    end;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Open)
            {
                ApplicationArea = all;
                Caption = 'Open';
                Image = ViewDetails;
                RunObject = Page "Employee Card";
                RunPageLink = "No." = FIELD("No.");
                RunPageMode = View;
                RunPageView = SORTING("No.");
                Scope = Repeater;
                ShortCutKey = 'Return';
                ToolTip = 'Open the card for the selected record.';
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Clear(Customer)
    end;

    var
        Customer: Record Customer;

}

