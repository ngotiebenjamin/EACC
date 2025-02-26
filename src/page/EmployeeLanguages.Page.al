page 52203548 "Employee Languages"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Languages";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Language"; rec.Language)
                {
                    Applicationarea = all;
                }
                field("Read"; rec.Read)
                {
                    Applicationarea = all;
                }
                field("Write"; rec.Write)
                {
                    Applicationarea = all;
                }
                field("Speak"; rec.Speak)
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

