report 52203425 "Appraisal List"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Appraisal List.rdlc';

    dataset
    {
        dataitem("Appraisal Header"; "Appraisal Header")
        {
            RequestFilterFields = "Calender Code", "MY Appraisal Status", "Employee No", "Level/Grade", Department, "New Employee", "Is Short Term", "Is Long Term", "Is Perfomance Improvement";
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
            column(JobTitle; JobTitle)
            {
            }
            column(JobGroup; JobGroup)
            {
            }
            column(AppraisalNo_AppraisalHeader; "Appraisal Header"."Appraisal No")
            {
            }
            column(EmployeeNo_AppraisalHeader; "Appraisal Header"."Employee No")
            {
            }
            column(EmployeeName_AppraisalHeader; "Appraisal Header"."Employee Name")
            {
            }
            column(LevelGrade_AppraisalHeader; "Appraisal Header"."Level/Grade")
            {
            }
            column(JobTitle_AppraisalHeader; "Appraisal Header"."Job Title")
            {
            }
            column(FunctionTeam_AppraisalHeader; "Appraisal Header"."Function/Team")
            {
            }
            column(AppraisalPeriod_AppraisalHeader; "Appraisal Header"."Appraisal Period")
            {
            }
            column(GoalSettingStartDate_AppraisalHeader; "Appraisal Header"."Goal Setting Start Date")
            {
            }
            column(GoalSettingEndDate_AppraisalHeader; "Appraisal Header"."Goal Setting End Date")
            {
            }
            column(GoalSettingStatus_AppraisalHeader; "Appraisal Header"."Goal Setting Status")
            {
            }
            column(AppraisalStartDate_AppraisalHeader; "Appraisal Header"."Appraisal Start Date")
            {
            }
            column(AppraisalEndDate_AppraisalHeader; "Appraisal Header"."Appraisal End Date")
            {
            }
            column(EYAppraisalStatus_AppraisalHeader; "Appraisal Header"."EY Appraisal Status")
            {
            }
            column(NoSeries_AppraisalHeader; "Appraisal Header"."No. Series")
            {
            }
            column(CreatedOn_AppraisalHeader; "Appraisal Header"."Created On")
            {
            }
            column(CreatedBy_AppraisalHeader; "Appraisal Header"."Created By")
            {
            }
            column(SupervisorUserId_AppraisalHeader; "Appraisal Header"."Supervisor User Id")
            {
            }
            column(EmployeeUserId_AppraisalHeader; "Appraisal Header"."Employee User Id")
            {
            }
            column(SupervisorNo_AppraisalHeader; "Appraisal Header"."Supervisor No")
            {
            }
            column(SupervisorName_AppraisalHeader; "Appraisal Header"."Supervisor Name")
            {
            }
            column(SupervisorTitle_AppraisalHeader; "Appraisal Header"."Supervisor Title")
            {
            }
            column(SupervisorFunctionTeam_AppraisalHeader; "Appraisal Header"."Supervisor Function/Team")
            {
            }
            column(MYAppraisalStatus_AppraisalHeader; "Appraisal Header"."MY Appraisal Status")
            {
            }
            column(Department_AppraisalHeader; "Appraisal Header".Department)
            {
            }
            column(MYStartDate_AppraisalHeader; "Appraisal Header"."MY Start Date")
            {
            }
            column(Peer1EmployeeNo_AppraisalHeader; "Appraisal Header"."Peer 1 Employee No")
            {
            }
            column(Peer1EmployeeName_AppraisalHeader; "Appraisal Header"."Peer 1 Employee Name")
            {
            }
            column(Peer2EmployeeNo_AppraisalHeader; "Appraisal Header"."Peer 2 Employee No")
            {
            }
            column(Peer2EmployeeName_AppraisalHeader; "Appraisal Header"."Peer 2 Employee Name")
            {
            }
            column(MYEndDate_AppraisalHeader; "Appraisal Header"."MY End Date")
            {
            }
            column(EYStartDate_AppraisalHeader; "Appraisal Header"."EY Start Date")
            {
            }
            column(EYEndDate_AppraisalHeader; "Appraisal Header"."EY End Date")
            {
            }
            column(NewEmpAppStatus_AppraisalHeader; "Appraisal Header"."New Emp. App. Status")
            {
            }
            column(HrUserId_AppraisalHeader; "Appraisal Header"."Hr UserId")
            {
            }
            column(ActionTaken_AppraisalHeader; "Appraisal Header"."Action Taken")
            {
            }
            column(NewEmployee_AppraisalHeader; "Appraisal Header"."New Employee")
            {
            }
            column(OverviewManager_AppraisalHeader; "Appraisal Header"."Overview Manager")
            {
            }
            column(ActionToImplement_AppraisalHeader; "Appraisal Header"."Action To Implement")
            {
            }
            column(OverviewManagerName_AppraisalHeader; "Appraisal Header"."Overview Manager Name")
            {
            }
            column(OverviewManagerUserID_AppraisalHeader; "Appraisal Header"."Overview Manager UserID")
            {
            }
            column(IsShortTerm_AppraisalHeader; "Appraisal Header"."Is Short Term")
            {
            }
            column(RecomendedAction_AppraisalHeader; "Appraisal Header"."Recomended Action")
            {
            }
            column(IsPerfomanceImprovement_AppraisalHeader; "Appraisal Header"."Is Perfomance Improvement")
            {
            }
            column(ProbationRecomendedAction_AppraisalHeader; "Appraisal Header"."Probation Recomended Action")
            {
            }
            column(ProbationExtended_AppraisalHeader; "Appraisal Header"."Probation Extended")
            {
            }
            column(GlobalDimension1Code_AppraisalHeader; "Appraisal Header"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_AppraisalHeader; "Appraisal Header"."Global Dimension 2 Code")
            {
            }
            column(GlobalDimension3Code_AppraisalHeader; "Appraisal Header"."Global Dimension 3 Code")
            {
            }
            column(GlobalDimension4Code_AppraisalHeader; "Appraisal Header"."Global Dimension 4 Code")
            {
            }
            column(GlobalDimension5Code_AppraisalHeader; "Appraisal Header"."Global Dimension 5 Code")
            {
            }
            column(GlobalDimension6Code_AppraisalHeader; "Appraisal Header"."Global Dimension 6 Code")
            {
            }
            column(TechnicalObjectiveScore_AppraisalHeader; "Appraisal Header"."Technical Objective Score")
            {
            }
            column(QualitativeObjectiveScore_AppraisalHeader; "Appraisal Header"."Qualitative Objective Score")
            {
            }
            column(OverViewManagerComments_AppraisalHeader; "Appraisal Header"."Over View Manager Comments")
            {
            }
            column(OverallScore_AppraisalHeader; "Appraisal Header"."Overall Score")
            {
            }
            column(IsLongTerm_AppraisalHeader; "Appraisal Header"."Is Long Term")
            {
            }
            column(SupervisorOverallComments_AppraisalHeader; "Appraisal Header"."Supervisor Overall Comments")
            {
            }
            column(OverviewRejectionComments_AppraisalHeader; "Appraisal Header"."Overview Rejection Comments")
            {
            }
            column(SupervisorRejectionComments_AppraisalHeader; "Appraisal Header"."Supervisor Rejection Comments")
            {
            }
            column(PIPRecomendedAction_AppraisalHeader; "Appraisal Header"."PIP Recomended Action")
            {
            }
            column(OnePointDone_AppraisalHeader; "Appraisal Header"."One Point Done")
            {
            }
            column(Eligibleforonepoint_AppraisalHeader; "Appraisal Header"."Eligible for one point")
            {
            }
            column(OverviewMidYearComments_AppraisalHeader; "Appraisal Header"."Overview Mid Year Comments")
            {
            }
            column(MidYearOverrallrating_AppraisalHeader; "Appraisal Header"."Mid Year Overrall rating")
            {
            }
            dataitem(Employee; Employee)
            {
                DataItemLink = "No." = FIELD("Employee No");
                column(DepartmentName_Employee; Employee."Department Name")
                {
                }
                column(JobDescription_Employee; Employee."Job Description")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                JobGroup := '';
                JobTitle := '';
                // IF Employee.GET("Appraisal Header"."Employee No") THEN
                //  BEGIN
                //    JobTitle:=Employee."Job Title";
                //    JobGroup:=Employee.Grade;
                //  END;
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
        JobTitle: Text;
        JobGroup: Text;
}

