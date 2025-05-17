report 52203522 Modify
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Modify.rdlc';

    dataset
    {
        dataitem("Appraisal Header"; "Appraisal Header")
        {
            DataItemTableView = WHERE("Goal Setting Status" = CONST(New), "Is Long Term" = CONST(true), "New Employee" = CONST(false), "Is Perfomance Improvement" = CONST(false), "Appraisal Period" = CONST('PERFORMANCE APPRAISAL 2023/2024'));

            trigger OnAfterGetRecord()
            begin
                "Appraisal Header"."Mid Year Overrall rating" := '';
                "Appraisal Header"."Supersor Two Mid Year Comments" := '';
                "Appraisal Header"."SupervisorOne MidYear Comments" := '';
                "Appraisal Header"."SupervisorOne MidYear Comments" := '';
                "Appraisal Header"."Mid Year Employee Comment" := '';
                "Appraisal Header"."Mid Year Overrall rating" := '';
                "Appraisal Header".Modify;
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
        EvaluatedSequence: Integer;
        EmpScale: Record "Employee Payroll Scales";
        SalaryScalePointers: Record "Salary Scale Pointers";
        PayrollSalaryCard: Record "Payroll Salary Card";
        DimensionValue: Record "Dimension Value";
        CompetenceCategories: Record "Competence Categories";
        UserSetup: Record "User Setup";
        HrAppraisalManagement: Codeunit "Hr Appraisal Management";
        EmployeeAppraisalCompetence: Record "Employee Appraisal Competence";
        CompetenceBehaviour: Record "Competence Behaviour";
        TrainingDuration: Duration;
}

