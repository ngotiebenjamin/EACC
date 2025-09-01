page 52204023 "Employee Positions"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Employee Positions";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Position Code"; Rec."Position Code")
                {
                    ApplicationArea = All;
                }
                field("Position Name"; Rec."Position Name")
                {
                    ApplicationArea = All;
                }
                field("Position Description"; Rec."Position Description")
                {
                    ApplicationArea = All;
                }
                field("Job Grade";Rec."Job Grade")
                {
                    ApplicationArea = All;
                }
                field("Reporting 1"; Rec."Reporting 1")
                {
                    ApplicationArea = all;
                }
                field("Reporting 2"; Rec."Reporting 2")
                {
                    ApplicationArea = all;
                }
            }
        }
        area(Factboxes)
        {

        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }
}