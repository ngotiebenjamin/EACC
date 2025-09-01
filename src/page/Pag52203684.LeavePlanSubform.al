page 52203684 "Leave Plan Subform"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Leave Plan Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Plan No."; Rec."Plan No.")
                {
                    ApplicationArea = all;
                    Editable = true;
                }
                field("Employee Code."; Rec."Employee Code.")
                {
                    ApplicationArea = all;
                    Editable = true;
                }
                field("Leave Code"; Rec."Leave Code")
                {
                    ApplicationArea = all;
                    Editable = true;
                }
                field("Leave Type Description"; Rec."Leave Type Description")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Leave Balance"; Rec."Leave Balance")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = all;
                }
                field("Days Planned"; Rec."Days Planned")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field(Holidays; Rec.Holidays)
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Weekend Days"; Rec."Weekend Days")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Total No Of Days"; Rec."Total No Of Days")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Line No"; Rec."Line No")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Apply)
            {
                ApplicationArea = all;
                Caption = 'Apply';
                Image = Apply;
                

                trigger OnAction()
                var
                    HRLeaveJnlManagement: Codeunit "HR Leave Jnl Management";
                begin
                    HRLeaveJnlManagement.ApplyLeaveFromLeavePlan(Rec);
                end;
            }
        }
    }
}

