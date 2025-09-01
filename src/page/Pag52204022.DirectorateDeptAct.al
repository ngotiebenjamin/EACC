page 52204022 "Directorate Dept Act"
{
    Caption = 'Directorate Department Activities';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    SourceTable = "Directorate-Departments";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Directorate; Rec.Directorate)
                {

                }
                field(Department; Rec.Department)
                {
                    ApplicationArea = All;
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