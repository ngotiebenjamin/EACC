page 52203667 "KRA List"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "KRA List";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No"; Rec."Entry No")
                {
                    Applicationarea = all;
                }
                field(Department; Rec.Department)
                {
                    Applicationarea = all;
                }
                field("KRA Description"; Rec."KRA Description")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
        }
    }
}

