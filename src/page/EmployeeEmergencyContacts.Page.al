page 52203531 "Employee Emergency Contacts"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Emergency Contacts";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Full Name"; Rec."Full Name")
                {
                    Applicationarea = all;
                }
                field(Relationship; Rec.Relationship)
                {
                    Applicationarea = all;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    Applicationarea = all;
                }
                field("Alternative Phone No."; Rec."Alternative Phone No.")
                {
                    Applicationarea = all;
                }
                field("Email Address"; Rec."Email Address")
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

