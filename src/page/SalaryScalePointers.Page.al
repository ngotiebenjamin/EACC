page 52203813 "Salary Scale Pointers"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Salary Scale Pointers";
    SourceTableView = SORTING(Sequence)
                      ORDER(Ascending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Scale; Rec.Scale)
                {
                    Applicationarea = all;
                }
                field(Step; Rec.Step)
                {
                    Applicationarea = all;
                }
                field("Employee Posting group"; Rec."Employee Posting group")
                {
                    Applicationarea = all;
                }
                field("Basic Pay"; Rec."Basic Pay")
                {
                    Applicationarea = all;
                }
                field(Sequence; Rec.Sequence)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Income & Deduction Configuartion")
            {
                Image = Column;
                ApplicationArea = all;
                RunObject = Page "Income/Deduction Configuration";
                RunPageLink = Scale = FIELD(Scale),
                                "Employee Posting group" = FIELD("Employee Posting group"),
                              Step = FIELD(Step);
            }
        }
    }
}

