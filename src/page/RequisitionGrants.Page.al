page 52203807 "Requisition Grants"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Requisition Donors";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Requisition No"; Rec."Requisition No")
                {
                    Applicationarea = all;
                    Visible = isSoap;
                }
                field("Donor Code"; Rec."Donor Code")
                {
                    Applicationarea = all;
                }
                field("Donor Name"; Rec."Donor Name")
                {
                    Applicationarea = all;
                }
                field(Percentage; rec.Percentage)
                {
                    Applicationarea = all;
                }
                field("Grant Start Date"; Rec."Grant Start Date")
                {
                    Applicationarea = all;
                }
                field("Grant End Date"; Rec."Grant End Date")
                {
                    Applicationarea = all;
                }
                field("Grant Activity"; Rec."Grant Activity")
                {
                    Applicationarea = all;
                }
                field("Grant Type"; Rec."Grant Type")
                {
                    Applicationarea = all;
                }
                field("Grant Status"; Rec."Grant Status")
                {
                    Applicationarea = all;
                }
                field(LineNo; rec.LineNo)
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

