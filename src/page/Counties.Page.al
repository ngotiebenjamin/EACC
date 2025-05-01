page 52203496 Counties
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = Counties;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(CountyCode; Rec."County Code")
                {
                    ApplicationArea = all;
                }
                field(County; Rec.County)
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }
}

