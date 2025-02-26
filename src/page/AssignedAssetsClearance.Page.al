page 52203460 "Assigned Assets Clearance"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Exit Company Assets";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                }
                field("Misc. Article Code"; Rec."Misc. Article Code")
                {
                    Applicationarea = all;
                }
                field(Description; Rec.Description)
                {
                    Applicationarea = all;
                }
                field("Asset Number"; Rec."Asset Number")
                {
                    Applicationarea = all;
                }
                field(Condition; Rec.Condition)
                {
                    Applicationarea = all;
                }
                field(Returned; Rec.Returned)
                {
                    Applicationarea = all;
                }
                field("Value on Return"; Rec."Value on Return")
                {
                    Applicationarea = all;
                }
                field("Line No."; Rec."Line No.")
                {
                    Applicationarea = all;
                }
                field("Exit no"; Rec."Exit no")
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

