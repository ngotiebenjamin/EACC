page 52203555 "Employee Proffessional Bodies"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Proffesional Bodies";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Body Code"; Rec."Body Code")
                {
                    Applicationarea = all;
                }
                field(Name; Rec.Name)
                {
                    Applicationarea = all;
                }
                field("From Date"; Rec."From Date")
                {
                    Applicationarea = all;
                }
                field("To Date"; Rec."To Date")
                {
                    Applicationarea = all;
                }
                field("Membership Number"; Rec."Membership Number")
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

