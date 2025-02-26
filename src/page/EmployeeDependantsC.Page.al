page 52203528 "Employee Dependants C"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Employee Depandants Change";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Full Name"; Rec."Full Name")
                {
                    Applicationarea = all;
                    Editable = LineEditable;
                }
                field("ID/Birth Certificate No."; Rec."ID/Birth Certificate No.")
                {
                    Applicationarea = all;
                    Editable = LineEditable;
                }
                field("Is Student"; Rec."Is Student")
                {
                    Applicationarea = all;
                }
                field(Relationship; Rec.Relationship)
                {
                    Applicationarea = all;
                    Editable = LineEditable;
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    Applicationarea = all;
                    Editable = LineEditable;
                }
                field(Age; Rec.Age)
                {
                    Applicationarea = all;
                    Editable = LineEditable;
                }

                field(Gender; Rec.Gender)
                {
                    Applicationarea = all;
                    Editable = LineEditable;
                }
                field("Action"; Rec.Action)
                {
                    Applicationarea = all;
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

    trigger OnAfterGetRecord()
    begin
        IanControlAppearance
    end;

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
        if Rec.Action in [Rec.Action::Retain] then
            LineEditable := false
        else
            LineEditable := true;
    end;
}

