page 52203812 "Salary Scale Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Employee Payroll Scales";


    layout
    {
        area(content)
        {
            group(General)
            {
                field(Scale; Rec.Scale)
                {
                    Applicationarea = all;
                }
                field(Sequence; Rec.Sequence)
                {
                    Applicationarea = all;
                }
                field("No. of Employees"; Rec."No. of Employees")
                {
                    Applicationarea = all;
                }
                field("Notice Period"; Rec."Notice Period")
                {
                    Applicationarea = all;
                }
                field("Leave Allowance Amount"; Rec."Leave Allowance Amount")
                {
                    Applicationarea = all;
                }
                field("Probation Notice Period"; Rec."Probation Notice Period")
                {
                    Applicationarea = all;
                }
                field("Inpatient Ward Entitlement"; Rec."Inpatient Ward Entitlement")
                {
                    Applicationarea = all;
                }
            }
            part(Control6; "Salary Scale Pointers")
            {
                ApplicationArea = all;
                SubPageLink = Scale = FIELD(Scale);
            }
        }
    }

    actions
    {
    }
}

