page 52203530 "Employee Earning & Deductions"
{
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
                field(Balance; rec.Balance)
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
                    Caption = 'Salary Advance No';
                }
                field(Grade; Rec.Grade)
                {
                    Applicationarea = all;
                }
                field(Pointer; rec.Pointer)
                {
                    Applicationarea = all;
                }
                field("No Of Periods"; Rec."No Of Periods")
                {
                    Applicationarea = all;
                }
                field("Executed periods"; Rec."Executed periods")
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

