page 52203901 "Employee Certifications"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Employee Certifications";

    layout
    {
        area(Content)
        {
            repeater("Certifications")
            {
                field("Employee No"; Rec."Employee No")
                {
                    ApplicationArea = All;
                    Visible = isSoap;
                }
                field("Entry No"; Rec."Entry No")
                {
                    ApplicationArea = all;
                    Visible = isSoap;
                }
                field("Completion Date"; Rec."Completion Date")
                {
                    ApplicationArea = all;
                }
                field("Training Description"; Rec."Training Description")
                {
                    ApplicationArea = all;
                }
                field("Training Institution"; Rec."Training Institution")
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

        }
    }
    var
        isSoap: Boolean;

    trigger OnOpenPage()
    begin
        isSoap := (GuiAllowed = false);
    end;
}