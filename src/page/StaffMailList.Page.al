page 52203849 "Staff Mail List"
{
    CardPageID = "Staff Mail Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Mail Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; Rec.No)
                {
                    Applicationarea = all;
                }
                field(Subject; Rec.Subject)
                {
                    Applicationarea = all;
                }
                field("Mail Body"; Rec."Mail Body")
                {
                    Applicationarea = all;
                }
                field(Sent; Rec.Sent)
                {
                    Applicationarea = all;
                }
                field("Created On"; Rec."Created On")
                {
                    Applicationarea = all;
                }
                field("Sent On"; Rec."Sent On")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }
}

