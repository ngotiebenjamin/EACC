page 52204020 "Key Activity"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    SourceTable = "Strategies Key Activity";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Key Activity"; Rec."Key Activity")
                {

                }
            }
        }
        area(Factboxes)
        {

        }
    }

    actions
    {
        area(Processing)
        {
            action(Activities)
            {
                Caption = 'Activities';
                Image = Add;
                ApplicationArea = all;
                RunObject = Page Activities;
                RunPageLink = "Strategic Objective" = FIELD("Strategic Objective"),
                              "Objective Line No." = FIELD("Objective Line No."), "Strategy Line No." = field("Strategy Line No."), "Key Activity Line No." = field("Line No.");
            }
        }
    }
}