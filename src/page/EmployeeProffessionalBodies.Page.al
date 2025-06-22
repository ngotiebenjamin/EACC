page 52203555 "Employee Proffessional Bodies"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Proffesional Bodies";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
               field("Membership Body"; Rec."Membership Body")
                {
                    ApplicationArea = All;
                }
                field("Membership Category";Rec."Membership Category")
                {
                    ApplicationArea = All;
                }
                field("Membership No";Rec."Membership No")
                {
                    ApplicationArea = All;
                }
                field("Renewal Frequency";Rec."Renewal Frequency")
                {
                    ApplicationArea = All;
                }
                field("Renewal Cost";Rec."Renewal Cost")
                {
                    ApplicationArea = All;
                }
                  field("Document Link";Rec."Document Link")
                {
                    ApplicationArea = All;
                  
                }
                field("From Date"; Rec."From Date")
                {
                    Applicationarea = all;
                }
                field("To Date"; Rec."To Date")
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

