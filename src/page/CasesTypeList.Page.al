page 52203467 "Cases Type List"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Cases List";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Case Code"; Rec."Case Code")
                {
                    Applicationarea = all;
                }
                field("Case Desription"; Rec."Case Desription")
                {
                    Applicationarea = all;
                }
                field("Case Category"; Rec."Case Category")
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

