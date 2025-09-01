page 52204024 "Mortgage Relief Setup"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Mortgage Relief Setup";

    layout
    {
        area(Content)
        {
            repeater(List)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = all;
                }
                field("Rate of Loan Interest %"; Rec."Rate of Loan Interest %")
                {
                    ApplicationArea = all;
                }
                field("Prescribed Market Int. Rate %"; Rec."Prescribed Market Int. Rate %")
                {
                    ApplicationArea = all;
                }
                field("Fringe Benefit Tax %"; Rec."Fringe Benefit Tax %")
                {
                    ApplicationArea = all;
                }
                field(Active; Rec.Active)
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