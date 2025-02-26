report 52203471 "Employees Deserving a Raise"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employees Deserving a Raise.rdlc';

    dataset
    {
        dataitem("Appraisal Header"; "Appraisal Header")
        {
            DataItemTableView = WHERE("Peer 2 Employee Name" = CONST('Yes'));
            RequestFilterFields = "MY Appraisal Status", "Employee No", "Level/Grade", Department;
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
            column(AppraisalCode_AppraisalHeader; "Appraisal Header"."Appraisal No")
            {
            }
            column(EmployeeNo_AppraisalHeader; "Appraisal Header"."Employee No")
            {
            }
            column(EmployeeName_AppraisalHeader; "Appraisal Header"."Employee Name")
            {
            }
            column(Department_AppraisalHeader; "Appraisal Header"."Level/Grade")
            {
            }
            column(AppraisalStartDate_AppraisalHeader; "Appraisal Header"."Job Title")
            {
            }
            column(AppraisalEndDate_AppraisalHeader; "Appraisal Header"."Function/Team")
            {
            }
            column(TotalKRAs_AppraisalHeader; "Appraisal Header"."Appraisal Period")
            {
            }
            column(TotalKPIs_AppraisalHeader; "Appraisal Header"."Goal Setting Start Date")
            {
            }
            column(CompletedKPIs_AppraisalHeader; "Appraisal Header"."Goal Setting End Date")
            {
            }
            column(Completion_AppraisalHeader; "Appraisal Header"."Goal Setting Status")
            {
            }
            column(DeparrtmentName_AppraisalHeader; "Appraisal Header"."Appraisal Start Date")
            {
            }
            column(CreatedBy_AppraisalHeader; "Appraisal Header"."Appraisal End Date")
            {
            }
            column(CreatedOn_AppraisalHeader; "Appraisal Header"."EY Appraisal Status")
            {
            }
            column(LastUpdatedBy_AppraisalHeader; "Appraisal Header"."No. Series")
            {
            }
            column(LastUpdatedOn_AppraisalHeader; "Appraisal Header"."Created On")
            {
            }
            column(SubmittedKPIs_AppraisalHeader; "Appraisal Header"."Created By")
            {
            }
            column(SubmissionProgress_AppraisalHeader; "Appraisal Header"."Supervisor User Id")
            {
            }
            column(Status_AppraisalHeader; "Appraisal Header"."Employee User Id")
            {
            }
            column(ActionID_AppraisalHeader; "Appraisal Header"."Supervisor No")
            {
            }
            column(TotalScoreKRA_AppraisalHeader; "Appraisal Header"."Supervisor Function/Team")
            {
            }
            column(AppraisalStatus_AppraisalHeader; "Appraisal Header"."MY Appraisal Status")
            {
            }
            column(AppraisalCalendar_AppraisalHeader; "Appraisal Header".Department)
            {
            }
            column(AppraisalPeriodName_AppraisalHeader; "Appraisal Header"."MY Start Date")
            {
            }
            column(SupervisorUserID_AppraisalHeader; "Appraisal Header"."Peer 1 Employee No")
            {
            }
            column(EmployeeSelected_AppraisalHeader; "Appraisal Header"."Peer 1 Employee Name")
            {
            }
            column(SelectedEmployeeName_AppraisalHeader; "Appraisal Header"."Peer 2 Employee No")
            {
            }
            column(DeservesaRaise_AppraisalHeader; "Appraisal Header"."Peer 2 Employee Name")
            {
            }
            column(JustificationofRaise_AppraisalHeader; "Appraisal Header"."MY End Date")
            {
            }
            column(TotalMaxKPIWeight_AppraisalHeader; "Appraisal Header"."Action Taken")
            {
            }
            column(TotalEmployeeScore_AppraisalHeader; "Appraisal Header"."New Employee")
            {
            }
            column(TotalSupervisorScore_AppraisalHeader; "Appraisal Header"."Overview Manager")
            {
            }
            column(TotalAgreedScore_AppraisalHeader; "Appraisal Header"."Action To Implement")
            {
            }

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
}

