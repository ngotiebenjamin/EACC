page 52203759 "Payroll Approval Entries"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Payroll Approval Line Entries";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Earnings & Deductions")
            {
                Image = StepInto;
                ApplicationArea = all;
                RunObject = Page "Earning & Deductions Approval";
                RunPageLink = "Employee Code" = FIELD("Employee No."),
                              "Payroll Period" = FIELD("Payroll Period");
            }
            action(Payslip)
            {
                Image = "Report";
                ApplicationArea = all;

                trigger OnAction()
                begin
                    PayrollSalaryCard.Reset();
                    PayrollSalaryCard.SetRange("Employee Code", Rec."Employee No.");
                    PayrollSalaryCard.SetRange(PayrollSalaryCard."Period Filter", Rec."Payroll Period");
                    REPORT.Run(REPORT::"Employee Payslip", true, false, PayrollSalaryCard);
                end;
            }
        }
    }

    var
        PayrollSalaryCard: Record "Payroll Salary Card";
}

