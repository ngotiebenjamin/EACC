page 52203490 "Contract Conditions"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Contract Conditions";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field(Condition; rec.Condition)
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

