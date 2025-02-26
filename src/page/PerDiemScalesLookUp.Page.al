page 52203773 "Per Diem Scales LookUp"
{
    Editable = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Per Diem Rates";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Transaction Code"; Rec."Transaction Code")
                {
                    Applicationarea = all;
                }
                field("Transaction Name"; Rec."Transaction Name")
                {
                    Applicationarea = all;
                }
                field("Account No"; Rec."Account No")
                {
                    Applicationarea = all;
                }
                field(Taxable; rec.Taxable)
                {
                    Applicationarea = all;
                }
                field("Tax Relief"; Rec."Tax Relief")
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

