page 52203738 "Next of Kin Details"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Beneficiaries";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("First Name"; Rec."Full Names")
                {
                    ApplicationArea = all;
                }
                field("ID/Birth Certificate No."; Rec."ID/Birth Certificate No.")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }
}

