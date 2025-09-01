page 52203890 "Training Staging Grants"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Training Staging Grants";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Donor Code"; Rec."Donor Code")
                {
                    Applicationarea = all;
                }
                field("Donor Name"; Rec."Donor Name")
                {
                    Applicationarea = all;
                }
                field("Percentage"; Rec.Percentage)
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

