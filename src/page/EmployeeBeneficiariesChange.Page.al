page 52203523 "Employee Beneficiaries Change"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Employee Beneficiaries Change";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Full Names"; Rec."Full Names")
                {
                    Applicationarea = all;
                }
                field(Type; Rec.Type)
                {
                    Applicationarea = all;
                }
                field(Relationship; Rec.Relationship)
                {
                    Applicationarea = all;
                }
                field("ID/Birth Certificate No."; Rec."ID/Birth Certificate No.")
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
                field("Date of Birth"; Rec."Date of Birth")
                {
                    Applicationarea = all;
                }
                field(Age; Rec.Age)
                {
                    Applicationarea = all;
                }
                field(Gender; Rec.Gender)
                {
                    Applicationarea = all;
                }
                field(Comments; Rec.Comments)
                {
                    Applicationarea = all;
                }
                field(Percentage; Rec.Percentage)
                {
                    Applicationarea = all;
                }
                field("Action"; Rec.Action)
                {
                    Applicationarea = all;
                }
                field("New Allocation"; Rec."New Allocation")
                {
                    Applicationarea = all;
                }
                field("No."; Rec."No.")
                {
                    Applicationarea = all;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                }
                field("Change No"; Rec."Change No")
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

