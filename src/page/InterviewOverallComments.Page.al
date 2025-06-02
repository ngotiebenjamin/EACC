page 52203646 "Interview Overall Comments"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Interview Overall Comments";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Applicant No"; Rec."Application No")
                {
                    Applicationarea = all;
                }
                field("Member No"; Rec."Member No")
                {
                    Applicationarea = all;
                }
                field("Comments"; rec.Comments)
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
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

