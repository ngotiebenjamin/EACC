page 52203423 "Academic Qualification"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Academic Qualification";
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                 field(Level; Rec.Level)
                {
                    Applicationarea = all;
                }
                field("Academic Sector";Rec."Academic Sector")
                {
                    ApplicationArea = All;
                }
               
                field(Qualification; Rec.Qualification)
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

