page 52204019 Strategies
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    AutoSplitKey = true;
    SourceTable = Strategies;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Strategies; Rec.Strategies)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(KeyActivity)
            {
                Caption = 'Key Activity';
                Image = Add;
                ApplicationArea = all;
                RunObject = Page "Key Activity";
                RunPageLink = "Strategic Objective" = FIELD("Strategic Objective"),
                                  "Objective Line No." = FIELD("External Line No."),"Strategy Line No." = field("Line No.");
            }
        }
    }

    var
        myInt: Integer;
}