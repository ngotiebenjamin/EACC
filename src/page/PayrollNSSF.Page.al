page 52203766 "Payroll NSSF"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Payroll NSSF Tiers";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Tier; Rec.Tier)
                {
                    Applicationarea = all;
                }
                field(Earnings; Rec.Earnings)
                {
                    Applicationarea = all;
                }
                field("Pensionable Earnings"; Rec."Pensionable Earnings")
                {
                    Applicationarea = all;
                }
                field("Tier 1 earnings"; Rec."Tier 1 earnings")
                {
                    Applicationarea = all;
                }
                field("Tier 1 Employee Deduction"; Rec."Tier 1 Employee Deduction")
                {
                    Applicationarea = all;
                }
                field("Tier 1 Employer Contribution"; Rec."Tier 1 Employer Contribution")
                {
                    Applicationarea = all;
                }
                field("Tier 2 earnings"; Rec."Tier 2 earnings")
                {
                    Applicationarea = all;
                }
                field("Tier 2 Employee Deduction"; Rec."Tier 2 Employee Deduction")
                {
                    Applicationarea = all;
                }
                field("Tier 2 Employer Contribution"; Rec."Tier 2 Employer Contribution")
                {
                    Applicationarea = all;
                }
                field("Lower Limit"; Rec."Lower Limit")
                {
                    Applicationarea = all;
                }
                field("Upper Limit"; Rec."Upper Limit")
                {
                    Applicationarea = all;
                }
                field(Percentage; Rec.Percentage)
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

