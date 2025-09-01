page 52203939 "Strategic Objective"
{
    ApplicationArea = All;
    Caption = 'Strategic Plan';
    PageType = Card;
    SourceTable = "Strategic Objective";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Strategic Objective"; Rec."Strategic Objective")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Strategic Objective field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    MultiLine = true;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field(Outline; Rec.Outline)
                {
                    MultiLine = true;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Outline field.', Comment = '%';
                }
            }
            part("Strategic Objectives Subform"; "Strategic Objectives Subform")
            {
                ApplicationArea = All;
                Caption = 'Strategic Objectives Subform';
                SubPageLink = "Strategic Objective Code" = field("Strategic Objective");
            }
        }

    }
    actions
    {
        area(Reporting)
        {
            action(StrategicPlanReport)
            {
                Caption = 'Strategic Plan Report';
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Report;
                PromotedOnly = true;
                Image = PrintDocument;
                trigger OnAction()
                var
                    StrategicPlan: Record "Strategic Objective";
                begin
                    StrategicPlan.Reset();
                    StrategicPlan.SetRange("Strategic Objective", Rec."Strategic Objective");
                    if StrategicPlan.FindFirst() then begin
                        Report.RunModal(Report::"Strategic Plan Report", true, false, StrategicPlan);
                    end;
                end;
            }
        }
    }
}
