page 52203554 "Employee Proffesional Bodies C"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Employee Proffesional Bodies C";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Body Code"; Rec."Body Code")
                {
                    Applicationarea = all;
                }
                field(Name; Rec.Name)
                {
                    Applicationarea = all;
                }
                field("From Date"; Rec."From Date")
                {
                    Applicationarea = all;
                }
                field("To Date"; Rec."To Date")
                {
                    Applicationarea = all;
                }
                field("Action"; Rec.Action)
                {
                    Applicationarea = all;
                }
                field("Membership No"; Rec."Membership No")
                {
                    Applicationarea = all;
                }
                field("Change No"; Rec."Change No")
                {
                    Applicationarea = all;
                    Visible = isSoap;
                }
                field("Line No."; Rec."Line No.")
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
        isSoap: Boolean;

    trigger OnOpenPage()
    begin
        isSoap := (GuiAllowed = false);
    end;
}

