page 52203710 "Misc. artical information ch"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Misc. Article Information CH";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Misc. Article Code"; Rec."Misc. Article Code")
                {
                    Applicationarea = all;
                }
                field(Description; Rec.Description)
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
                field("Serial No."; Rec."Serial No.")
                {
                    Applicationarea = all;
                }
                field("Asset Number"; Rec."Asset Number")
                {
                    Applicationarea = all;
                }
                field("Change No"; Rec."Change No")
                {
                    Applicationarea = all;
                    Visible = isSoap;
                }
                field("Action"; Rec.Action)
                {
                    Applicationarea = all;
                }
                field("Line No."; Rec."Line No.")
                {
                    Applicationarea = all;
                    Visible = Issoap;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                }
                field(Value; Rec.Value)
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

