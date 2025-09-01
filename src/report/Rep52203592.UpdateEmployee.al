report 52203592 "Update Employee"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Update Employee.rdlc';

    dataset
    {
    }

    requestpage
    {

        layout
        {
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
        EmployeeDataStaging.Reset();
        if EmployeeDataStaging.FindSet then begin
            repeat
                if Employee.Get(EmployeeDataStaging."Employee No.") then begin
                    Employee."Global Dimension 1 Code" := EmployeeDataStaging.Department;
                    //Employee.VALIDATE("Global Dimension 1 Code");
                    Employee."Global Dimension 2 Code" := EmployeeDataStaging."Branch Code";
                    //Employee.VALIDATE("Global Dimension 2 Code");
                    Employee.Modify(true);
                end;
            until EmployeeDataStaging.Next = 0;
        end;
    end;

    var
        Employee: Record Employee;
        EmployeeDataStaging: Record "Employee Data Staging";
}

