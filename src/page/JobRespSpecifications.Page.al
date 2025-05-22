page 52203662 "Job Resp. Specifications"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Job Resp. Specifications";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No."; Rec."Line No.")
                {
                    Editable = false;
                }
                field("Job Id"; Rec."Job Id")
                {
                    Editable = false;
                }
                field("Responsibility Line No"; Rec."Responsibility Line No")
                {
                    Editable = false;
                }
                field(Specification; Rec.Specification)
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

