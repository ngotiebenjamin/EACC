page 52203549 "Employee Leave Balances"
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
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        Rec.SetFilter(Status, '%1', Rec.Status::Active);
    end;

    trigger OnOpenPage()
    begin
        Rec.SetFilter(Status, '%1', Rec.Status::Active);
    end;
}

