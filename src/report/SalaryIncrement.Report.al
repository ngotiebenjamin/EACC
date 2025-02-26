report 52203579 "Salary Increment"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    ProcessingOnly = true;

    dataset
    {
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(Direction; Direction)
                {
                }
                field("Increment For One Grade"; "Increment For One Grade")
                {
                }
                field(Grade; Grade)
                {
                    TableRelation = "Employee Payroll Scales".Scale;
                }
                field("Increment For All Grades"; "Increment For All Grades")
                {
                }
                field("Use Percentage"; "Use Percentage")
                {
                }
                field(Percentage; Percentage)
                {
                }
                field("Use Fixed Amount"; "Use Fixed Amount")
                {
                }
                field(Amount; Amount)
                {
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPostReport()
    begin
        if "Use Fixed Amount" then
            if Amount = 0 then
                Error('You must specify amount');

        if "Use Percentage" then
            if Percentage = 0 then
                Error('You must specify percentage');


        if "Increment For One Grade" then
            if Grade = '' then
                Error('You have to specify the grade');

        if (not "Use Fixed Amount") and (not "Use Percentage") then
            Error('You have to specify the method of modification');

        if (not "Increment For All Grades") and (not "Increment For One Grade") then
            Error('You have to specify area to modify');

        if Direction in [Direction::Positive] then begin
            if "Increment For All Grades" then begin
                EmployeePayrollScales.Reset();
                if EmployeePayrollScales.FindSet then begin
                    repeat
                        SalaryScalePointers.Reset();
                        SalaryScalePointers.SetRange(Scale, EmployeePayrollScales.Scale);
                        if SalaryScalePointers.FindSet then begin
                            repeat
                                if "Use Percentage" then
                                    SalaryScalePointers."Basic Pay" := Round((SalaryScalePointers."Basic Pay" * (Percentage / 100)) + SalaryScalePointers."Basic Pay", 1, '=');
                                if "Use Fixed Amount" then
                                    SalaryScalePointers."Basic Pay" := SalaryScalePointers."Basic Pay" + Amount;
                                SalaryScalePointers.Modify(true);
                            until SalaryScalePointers.Next = 0;
                        end;
                    until EmployeePayrollScales.Next = 0;
                end;
            end;
        end;


        if Direction in [Direction::Negative] then begin
            if "Increment For All Grades" then begin
                EmployeePayrollScales.Reset();
                if EmployeePayrollScales.FindSet then begin
                    repeat
                        SalaryScalePointers.Reset();
                        SalaryScalePointers.SetRange(Scale, EmployeePayrollScales.Scale);
                        if SalaryScalePointers.FindSet then begin
                            repeat
                                if "Use Percentage" then
                                    SalaryScalePointers."Basic Pay" := Round(SalaryScalePointers."Basic Pay" - (SalaryScalePointers."Basic Pay" * (Percentage / 100)), 1, '=');
                                if "Use Fixed Amount" then
                                    SalaryScalePointers."Basic Pay" := SalaryScalePointers."Basic Pay" - Amount;
                                SalaryScalePointers.Modify(true);
                            until SalaryScalePointers.Next = 0;
                        end;
                    until EmployeePayrollScales.Next = 0;
                end;
            end;
        end;


        if Direction in [Direction::Positive] then begin
            if "Increment For One Grade" then begin
                EmployeePayrollScales.Reset();
                EmployeePayrollScales.SetRange(Scale, Grade);
                if EmployeePayrollScales.FindSet then begin
                    repeat
                        SalaryScalePointers.Reset();
                        SalaryScalePointers.SetRange(Scale, EmployeePayrollScales.Scale);
                        if SalaryScalePointers.FindSet then begin
                            repeat
                                if "Use Percentage" then
                                    SalaryScalePointers."Basic Pay" := Round((SalaryScalePointers."Basic Pay" * (Percentage / 100)) + SalaryScalePointers."Basic Pay", 1, '=');
                                if "Use Fixed Amount" then
                                    SalaryScalePointers."Basic Pay" := SalaryScalePointers."Basic Pay" + Amount;
                                SalaryScalePointers.Modify(true);
                            until SalaryScalePointers.Next = 0;
                        end;
                    until EmployeePayrollScales.Next = 0;
                end;
            end;
        end;


        if Direction in [Direction::Negative] then begin
            if "Increment For One Grade" then begin
                EmployeePayrollScales.Reset();
                EmployeePayrollScales.SetRange(Scale, Grade);
                if EmployeePayrollScales.FindSet then begin
                    repeat
                        SalaryScalePointers.Reset();
                        SalaryScalePointers.SetRange(Scale, EmployeePayrollScales.Scale);
                        if SalaryScalePointers.FindSet then begin
                            repeat
                                if "Use Percentage" then
                                    SalaryScalePointers."Basic Pay" := Round(SalaryScalePointers."Basic Pay" - (SalaryScalePointers."Basic Pay" * (Percentage / 100)), 1, '=');
                                if "Use Fixed Amount" then
                                    SalaryScalePointers."Basic Pay" := SalaryScalePointers."Basic Pay" - Amount;
                                SalaryScalePointers.Modify(true);
                            until SalaryScalePointers.Next = 0;
                        end;
                    until EmployeePayrollScales.Next = 0;
                end;
            end;
        end;


        Employee.Reset();
        Employee.SetFilter("Employee Status", '=%1|=%2', Employee.Status::Active, Employee."Employee Status"::OnLeave);
        if Employee.FindSet then begin
            repeat
                Employee.Validate(Pointer);
                Employee.Modify(true);
            until Employee.Next = 0;
        end;
    end;

    var
        EmployeePayrollScales: Record "Employee Payroll Scales";
        SalaryScalePointers: Record "Salary Scale Pointers";
        "Increment For One Grade": Boolean;
        "Increment For All Grades": Boolean;
        Percentage: Decimal;
        "Use Percentage": Boolean;
        "Use Fixed Amount": Boolean;
        Amount: Decimal;
        ProgressWindow: Dialog;
        GradeCount: Integer;
        Direction: Option Positive,Negative;
        Grade: Code[5];
        Employee: Record Employee;
}

