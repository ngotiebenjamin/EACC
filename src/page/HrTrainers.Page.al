page 52203619 "Hr Trainers"
{
    //CardPageID = "Hr Trainers Card";
    // DeleteAllowed = false;
    // Editable = false;
    // InsertAllowed = false;
    // ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Hr Trainers";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; rec.No)
                {
                    Applicationarea = all;
                }
                field(Name; rec.Name)
                {
                    Applicationarea = all;
                }
                field(Address; rec.Address)
                {
                    Applicationarea = all;
                }
                field("Postal Code"; Rec."Postal Code")
                {
                    Applicationarea = all;
                }
                field(City; rec.City)
                {
                    Applicationarea = all;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    Applicationarea = all;
                }
                field("Phone No"; Rec."Phone No")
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

