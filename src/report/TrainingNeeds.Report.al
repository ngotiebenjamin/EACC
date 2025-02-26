report 52203586 "Training Needs"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Training Needs.rdlc';

    dataset
    {
        dataitem("Training Need"; "Training Need")
        {
            DataItemTableView = WHERE("From Appraisal" = CONST(true));
            column(CompanyName; CompanyInformation.Name)
            {
            }
            column(CompanyPicture; CompanyInformation.Picture)
            {
            }
            column(CompanyAddress; CompanyInformation.Address)
            {
            }
            column(CompanyPhone; CompanyInformation."Phone No.")
            {
            }
            column(CompanyLocation; CompanyInformation.Location)
            {
            }
            column(CompanyEmail; CompanyInformation."E-Mail")
            {
            }
            column(CompanyWebsite; CompanyInformation."E-Mail")
            {
            }
            column(CompanyPostCode; CompanyInformation."Post Code")
            {
            }
            column(Code_TrainingNeed; "Training Need"."Document No")
            {
            }
            column(Description_TrainingNeed; "Training Need".Description)
            {
            }
            column(GlobalDimension1Code_TrainingNeed; "Training Need"."Global Dimension 1 Code")
            {
            }
            column(CreatedBy_TrainingNeed; "Training Need"."Created By")
            {
            }
            column(CreatedOn_TrainingNeed; "Training Need"."Created On")
            {
            }
            column(EmployeeSpecific_TrainingNeed; "Training Need"."Employee Specific")
            {
            }
            column(EmployeeNo_TrainingNeed; "Training Need"."Employee No")
            {
            }
            column(EmployeeName_TrainingNeed; "Training Need"."Employee Name")
            {
            }
            column(FromAppraisal_TrainingNeed; "Training Need"."From Appraisal")
            {
            }
            column(AppraisalCalender_TrainingNeed; "Training Need"."Appraisal Calender")
            {
            }
            column(AppraisalPeriod_TrainingNeed; "Training Need"."Appraisal Period")
            {
            }
            column(Supervisor_TrainingNeed; "Training Need".Supervisor)
            {
            }
            column(TrainingSource_TrainingNeed; "Training Need"."Training Source")
            {
            }
            column(TrainingObjective_TrainingNeed; "Training Need"."Training Objective")
            {
            }
            column(JobTitle; JobTitle)
            {
            }
            column(Department; Department)
            {
            }
            column(JobGroup; JobGroup)
            {
            }

            trigger OnAfterGetRecord()
            begin
                JobTitle := '';
                Department := '';
                if Employee.Get() then begin
                    JobTitle := Employee."Job Title";
                    JobGroup := Employee.Grade;
                    Department := Employee."Global Dimension 1 Code";
                end;
            end;

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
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
        CompanyInformation: Record "Company Information";
        Employee: Record Employee;
        JobTitle: Text;
        Department: Text;
        JobGroup: Text;
}

