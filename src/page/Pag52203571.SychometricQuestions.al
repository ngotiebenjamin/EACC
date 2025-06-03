page 52203571 "Sychometric Questions"
{
    ApplicationArea = All;
    Caption = 'Psychometric Questions';
    PageType = List;
    SourceTable = "Sychometric Question";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Question; Rec.Question)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Question field.', Comment = '%';
                }
                field("Preferred Answer"; Rec."Preferred Answer")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Preferred Answer field.', Comment = '%';
                }
            }
        }
    }
    actions{
        area(Processing)
        {
            action(Generate)
            {
                ApplicationArea = All;
                Caption = 'Answers';
                Image = Answers;
                RunObject = Page "Sychometric Question Answers";
                RunPageLink = Question = field(Question);
                Promoted = true;
                PromotedCategory = Process;
            }
        }
    }
}
