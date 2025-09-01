report 52203642 "Update Supervisors"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './ssrs/Reporting Chart.rdl';

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = where(Status = const(active));
            RequestFilterFields = "No.";
            column(No_; "No.")
            {
            }
            column(FullName; FullName)
            {
            }
            column(Directorate_Name; "Directorate Name")
            {
            }
            column(Department_Name; "Department Name")
            {
            }
            column(Division_Name; "Division Name")
            {
            }
            column(SuperVisor1; SuperVisor1)
            {
            }
            column(SuperVisor2; SuperVisor2)
            {
            }
            trigger OnAfterGetRecord()
            begin
                if ("Job Title" = 'CH-ARC') OR ("Job Title" = 'COMM') OR ("Job Title" = 'CHAIR') OR ("Job Title" = 'DIR') OR
                ("Job Title" = 'AD')
                 OR ("Job Title" = 'DD') OR ("Job Title" = 'CEO') then
                    CurrReport.Skip();

                Clear(SuperVisor2);
                DepartmentValue.Reset();
                DepartmentValue.SetRange("Global Dimension No.", 2);
                DepartmentValue.SetRange(Code, Employee."Global Dimension 2 Code");
                if DepartmentValue.FindFirst() then begin
                    DepartmentValue.CalcFields("Headed By Name");
                    SuperVisor2 := DepartmentValue."Headed By";
                    Employee."Supervisor Two" := SuperVisor2;
                    Employee.Validate("Supervisor Two");
                end;

                Clear(SuperVisor1);
                DivisionValue.Reset();
                DivisionValue.SetRange("Global Dimension No.", 3);
                DivisionValue.SetRange(Code, Employee."Global Dimension 3 Code");
                if DivisionValue.FindFirst() then begin
                    DivisionValue.CalcFields("Headed By Name");
                    SuperVisor1 := DivisionValue."Headed By";
                    Employee."Manager No." := SuperVisor1;
                    Employee.Validate("Manager No.");
                end;

                Modify();
            end;

            trigger OnPreDataItem()
            begin

            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {

            }
        }

        actions
        {
            area(processing)
            {
                action(LayoutName)
                {

                }
            }
        }
    }

    var
        SuperVisor1: Text;
        SuperVisor2: Text;
        DepartmentValue: Record "Dimension Value";
        DivisionValue: Record "Dimension Value";
}