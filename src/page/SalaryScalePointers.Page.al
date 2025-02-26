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
                field(Pointer; Rec.Pointer)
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
                RunObject = Page "Income/Deduction Configuarion";
                RunPageLink = Scale = FIELD(Scale),
                              Pointer = FIELD(Pointer);
            }
        }
    }
}

