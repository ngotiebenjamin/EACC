page 52203680 "Leave Days To Accrue Matrix"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Leave Days To Accrue Matrix";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee Grade Code"; Rec."Employee Grade Code")
                {
                    ApplicationArea = all;
                }
                field("Grade Description"; Rec."Grade Description")
                {
                    ApplicationArea = all;
                }
                field("Days To Assign"; Rec."Days To Assign")
                {
                    ApplicationArea = all;
                }
                field("Days To Accrue"; Rec."Days To Accrue")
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

