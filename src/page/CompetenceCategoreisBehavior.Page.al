page 52203483 "Competence Categoreis Behavior"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Competence Behaviour";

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
                field("staff category"; Rec."Staff Category")
                {
                    Applicationarea = all;
                }
                field(Category; rec.Category)
                {
                    Applicationarea = all;
                }
                field(Behaviour; Rec.Behaviour)
                {
                    Applicationarea = all;
                }
                field("Behaviour Description"; Rec."Behaviour Description")
                {
                    Applicationarea = all;
                }
                field(Weight; Rec.Weigths)
                {
                    Caption = 'Weight';
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }
}

