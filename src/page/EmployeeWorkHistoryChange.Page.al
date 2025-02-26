page 52203563 "Employee Work History Change"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Employee Work History CH";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Work Done"; Rec."Work Done")
                {
                    Applicationarea = all;
                }
                field("Institution/Company"; Rec."Institution/Company")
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
                field("Position Held"; Rec."Position Held")
                {
                    Applicationarea = all;
                }
                field("Key Experience"; Rec."Key Experience")
                {
                    Applicationarea = all;
                }
                field("Salary on Leaving"; Rec."Salary on Leaving")
                {
                    Applicationarea = all;
                }
                field("Reason For Leaving"; Rec."Reason For Leaving")
                {
                    Applicationarea = all;
                }
                field(Comments; Rec.Comments)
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
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                }
                field("Line No."; Rec."Line No.")
                {
                    Applicationarea = all;
                    Visible = isSoap;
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

