page 52203550 "Employee Leave Balances-Sec"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = Employee;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    Applicationarea = all;
                }
                field("Full Name"; Rec."Full Name")
                {
                    Applicationarea = all;
                }
                field("Annual Leave Balance"; Rec."Annual Leave Balance")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 3 Code"; Rec."Global Dimension 3 Code")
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

