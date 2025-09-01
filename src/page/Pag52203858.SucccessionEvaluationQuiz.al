page 52203858 "Succcession Evaluation Quiz"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Succession Evaluation Question";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No"; Rec."Line No")
                {
                    Editable = false;
                }
                field(Question; rec.Question)
                {
                    Applicationarea = all;
                }
                field(Score; Rec."Prefered Answer")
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

