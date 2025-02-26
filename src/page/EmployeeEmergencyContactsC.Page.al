page 52203532 "Employee Emergency Contacts C"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Employee Emergency Contacts C";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Full Name"; Rec."Full Name")
                {
                    Applicationarea = all;
                }
                field(Relationship; Rec.Relationship)
                {
                    Applicationarea = all;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    Applicationarea = all;
                }
                field("Email Address"; Rec."Email Address")
                {
                    Applicationarea = all;
                }
                field("Action"; Rec.Action)
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                    Visible = isSoap;
                }
                field("Change No"; Rec."Change No")
                {
                    Applicationarea = all;
                    Visible = isSoap;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec.Action := Rec.Action::"New Addition";
    end;

    var
        LineEditable: Boolean;
        isSoap: Boolean;

    trigger OnOpenPage()
    begin
        isSoap := (GuiAllowed = false);
    end;

    local procedure IanControlAppearance()
    begin
    end;
}

