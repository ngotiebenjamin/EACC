page 52203457 "Areas of Further Development"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Areas of Further Development";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No."; Rec."Line No.")
                {
                    Applicationarea = all;
                    Visible = isSoap;
                }
                field("Appraisal No."; Rec."Appraisal No.")
                {
                    Applicationarea = all;
                    Visible = isSoap;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                    Visible = isSoap;
                }
                field(Weakness; rec.Weakness)
                {
                    Applicationarea = all;
                }
                field("Training Needed"; Rec."Training Needed")
                {
                    Applicationarea = all;
                }
                field("Support Needed"; Rec."Support Needed")
                {
                    Applicationarea = all;
                }
                field("Status Comment"; Rec."Status Comment")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("Development Plans")
            {
                action("&Development Plan")
                {
                    Image = Add;
                    ApplicationArea = all;
                    RunObject = Page "Weakness Development Plan";
                    RunPageLink = "Wekaness Line No." = FIELD("Line No."),
                                  "Appraisal No." = FIELD("Appraisal No."),
                                  "Employee No." = FIELD("Employee No.");
                }
            }
        }
    }
    var
        IsSoap: Boolean;

    trigger OnOpenPage()
    begin
        IsSoap := (GuiAllowed = false);
    end;
}

