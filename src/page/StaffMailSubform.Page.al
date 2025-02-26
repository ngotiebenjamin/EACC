page 52203850 "Staff Mail Subform"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Mail Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No"; Rec."Employee No")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("First Name"; Rec."First Name")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Full Name"; Rec."Full Name")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Company E-Mail"; Rec."Company E-Mail")
                {
                    Applicationarea = all;
                }
                field("Sent"; Rec.Sent)
                {
                    Editable = false;
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }
}

