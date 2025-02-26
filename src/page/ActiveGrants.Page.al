page 52203428 "Active Grants"
{
    Caption = 'Active Grants';
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Donor List";
    SourceTableView = where(Status = const(Active));

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Donor Code"; Rec."Donor Code")
                {
                    ApplicationArea = all;
                    Caption = 'Grant Code';
                    ToolTip = 'Specifies the customer numbers that are displayed in the My Customer Cue on the Role Center.';
                    Width = 4;
                }
                field("Donor Name"; Rec."Donor Name")
                {
                    ApplicationArea = all;
                    Caption = 'Grant Name';
                    DrillDown = false;
                    Lookup = false;
                    ToolTip = 'Specifies the name of the customer.';
                    Width = 20;
                }
                field("Grant Activity"; Rec."Grant Activity")
                {
                    ApplicationArea = all;
                    Caption = 'Grant Activity';
                }
                field("Grant Start Date"; Rec."Grant Start Date")
                {
                    ApplicationArea = all;
                    Caption = 'Department';
                    DrillDown = false;
                    Lookup = false;
                    ToolTip = 'Specifies the Department of the employee';
                    Width = 8;
                }
                field("Grant End Date"; Rec."Grant End Date")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the Annual Leave Balance.';
                }
                field("Grant Accountant"; Rec."Grant Accountant")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the Annual Leave Balance.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Clear(Customer)
    end;

    var
        Customer: Record Customer;

}

