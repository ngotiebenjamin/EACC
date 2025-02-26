page 52203524 "Employee Bio Data Change"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Employee Bio Data Change";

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
                field("Change No."; Rec."Change No.")
                {
                    Applicationarea = all;
                    Visible = isSoap;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                }
                field("Phone Number"; Rec."Phone Number")
                {
                    Applicationarea = all;
                }
                field("Personal E-mail"; Rec."Personal E-mail")
                {
                    Applicationarea = all;
                }
                field("Passport No"; Rec."Passport No")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }

    var
        isSoap: Boolean;

    trigger OnOpenPage()
    begin
        isSoap := (GuiAllowed = false);
    end;
}

