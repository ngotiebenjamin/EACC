page 52203763 "Payroll General Setup"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Payroll Vital Setup";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Tax Relief"; Rec."Tax Relief")
                {
                    Applicationarea = all;
                }
                field("Insurance Relief"; Rec."Insurance Relief")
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

