page 52203847 "Staff Loans"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Staff Loans";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    Applicationarea = all;
                }
                field("Loan Name"; Rec."Loan Name")
                {
                    Applicationarea = all;
                }
                field("Maximum Amount"; Rec."Maximum Amount")
                {
                    Applicationarea = all;
                }
                field("Repayment Period"; Rec."Repayment Period")
                {
                    Applicationarea = all;
                }
                field(Instalments; Rec.Instalments)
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

