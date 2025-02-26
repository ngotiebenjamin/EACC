page 52203565 "Ess Files"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "ESS Files";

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
                field("File Name"; Rec."File Name")
                {
                    Applicationarea = all;
                }
                field("File Path"; Rec."File Path")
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

