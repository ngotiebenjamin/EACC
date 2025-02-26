page 52203631 "Induction Departments"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Induction Departments";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Department; Rec.Department)
                {
                    Applicationarea = all;
                }
                field(HOD; Rec.HOD)
                {
                    Applicationarea = all;
                }
                field("HOD Name"; Rec."HOD Name")
                {
                    Editable = false;
                }
                field(Substitute; Rec.Substitute)
                {
                    Applicationarea = all;
                }
                field("Substitute Name"; Rec."Substitute Name")
                {
                    Editable = false;
                }
                field(Sequence; Rec.Sequence)
                {
                    Applicationarea = all;
                }
                field(Location; Rec.Location)
                {
                    Applicationarea = all;
                }
                field("Is Mandatory"; Rec."Is Mandatory")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Induction Items")
            {
                Image = Item;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Induction Items";
                RunPageLink = Department = FIELD(Department);
            }
        }
    }
}

