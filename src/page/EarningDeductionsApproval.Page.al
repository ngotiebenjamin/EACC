page 52203509 "Earning & Deductions Approval"
{
    Editable = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Payroll Employee Transaction";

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
                field(Amount; Rec.Amount)
                {
                    Applicationarea = all;
                }
                field("Temporary Transaction"; Rec."Temporary Transaction")
                {
                    Applicationarea = all;
                }
                field(Balance; Rec.Balance)
                {
                    Editable = true;
                }
                field("Period Month"; Rec."Period Month")
                {
                    Editable = false;
                }
                field("Period Year"; Rec."Period Year")
                {
                    Editable = false;
                }
                field("Payroll Period"; Rec."Payroll Period")
                {
                    Editable = false;
                }
                field("Loan Number"; Rec."Loan Number")
                {
                    Applicationarea = all;
                }
                field("Imprest No"; Rec."Imprest No")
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

