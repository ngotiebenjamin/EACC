page 52203893 Tribes
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = Tribes;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Tribe; Rec.Tribe)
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

