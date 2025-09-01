page 52203562 "Employee Work History"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Work History";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Position Held"; Rec."Position Held")
                {
                    Applicationarea = all;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Applicationarea = all;
                }
                field("Institution/Company"; Rec."Institution/Company")
                {
                    Applicationarea = all;
                }
                field("From Date"; Rec."From Date")
                {
                    Applicationarea = all;
                }
                field("To Date"; Rec."To Date")
                {
                    Applicationarea = all;
                }
                field("From Year"; Rec."From Year")
                {
                    ApplicationArea = all;
                }
                field("To Year"; Rec."To Year")
                {
                    ApplicationArea = all;
                }
                field("Job Responsibility"; Rec."Job Responsibility")
                {
                    Applicationarea = all;
                }
                field("Salary on Leaving"; Rec."Salary on Leaving")
                {
                    Applicationarea = all;
                }
                field("Reason For Leaving"; Rec."Reason For Leaving")
                {
                    Applicationarea = all;
                }
                field(Comments; Rec.Comments)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        EmployeeWorkHistory.Reset();
        EmployeeWorkHistory.SetRange("Employee No.", Rec."Employee No.");
        if EmployeeWorkHistory.FindFirst() then begin
            repeat
            // EmployeeWorkHistory.TestField("Institution/Company");
            // EmployeeWorkHistory.TestField("From Date");
            // EmployeeWorkHistory.TestField("To Date");
            until EmployeeWorkHistory.Next = 0;
        end;
    end;

    var
        EmployeeWorkHistory: Record "Employee Work History";
}

