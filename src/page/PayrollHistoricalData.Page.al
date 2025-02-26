page 52203764 "Payroll Historical Data"
{
    DeleteAllowed = true;
    Editable = true;
    InsertAllowed = true;
    ModifyAllowed = true;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Payroll Historical Data";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Period Month"; Rec."Period Month")
                {
                    Applicationarea = all;
                }
                field("Period Year"; Rec."Period Year")
                {
                    Applicationarea = all;
                }
                field("Taxable Pay"; Rec."Taxable Pay")
                {
                    Applicationarea = all;
                }
                field(Paye; Rec.Paye)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }
}

