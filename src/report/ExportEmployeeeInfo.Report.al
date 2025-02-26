report 52203485 "Export Employeee Info"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Export Employeee Info.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {

            trigger OnAfterGetRecord()
            begin
                EmployeeDataStaging.Init;
                EmployeeDataStaging."Employee No." := Employee."No.";
                EmployeeDataStaging."Branch Code" := Employee."Global Dimension 2 Code";
                EmployeeDataStaging.Department := Employee."Global Dimension 1 Code";
                EmployeeDataStaging.Insert;
            end;
        }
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

    var
        EmployeeDataStaging: Record "Employee Data Staging";
}

