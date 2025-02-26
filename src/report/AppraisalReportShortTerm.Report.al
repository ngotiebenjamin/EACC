report 52203427 "Appraisal Report Short Term"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Appraisal Report Short Term.rdlc';

    dataset
    {
        dataitem("Appraisal Header"; "Appraisal Header")
        {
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
            dataitem("Employee Appraisal KRAs"; "Employee Appraisal KRAs")
            {
                DataItemLink = "Appraisal No" = FIELD("Appraisal No"), "Employee No" = FIELD("Employee No");
                column(LineNo_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."Line No")
                {
                }
                column(AppraisalNo_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."Appraisal No")
                {
                }
                column(EmployeeNo_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."Employee No")
                {
                }
                column(KRA_EmployeeAppraisalKRAs; "Employee Appraisal KRAs".KRA)
                {
                }
                column(PerfomanceLevel_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."Perfomance Level")
                {
                }
                column(PerfomanceComment_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."Perfomance Comment")
                {
                }
                column(AppraiseeSelfRating_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."Appraisee Self Rating")
                {
                }
                column(AppraiserRating_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."Appraiser Rating")
                {
                }
                column(AgreedRating_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."Agreed Rating")
                {
                }
                column(RatingComments_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."Rating Comments")
                {
                }
                column(EmployeeComments_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."Employee Comments")
                {
                }
                column(NewEmpSupervisorComment_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."New Emp. Supervisor Comment")
                {
                }
                column(NewEmpSelfRating_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."New Emp. Self Rating")
                {
                }
                column(NewEmpSupervisorRating_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."New Emp. Supervisor Rating")
                {
                }
                column(NewEmpHrRating_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."New Emp. Hr Rating")
                {
                }
                column(NewEmpComments_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."New Emp. Comments")
                {
                }
                column(NewEmpHrComments_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."New Emp. Hr Comments")
                {
                }
                column(MoveToPIP_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."Move To PIP")
                {
                }
                column(TotalWeigth_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."Total Weigth")
                {
                }
                column(MaximumWeight_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."Maximum Weight")
                {
                }
                dataitem("Employee Appraisal KPIs"; "Employee Appraisal KPIs")
                {
                    DataItemLink = "Appraisal No" = FIELD("Appraisal No"), "KRA Line No" = FIELD("Line No"), "Employee No" = FIELD("Employee No");
                    column(LineNo_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Line No")
                    {
                    }
                    column(KRALineNo_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."KRA Line No")
                    {
                    }
                    column(AppraisalNo_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Appraisal No")
                    {
                    }
                    column(EmployeeNo_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Employee No")
                    {
                    }
                    column(Objective_EmployeeAppraisalKPIs; "Employee Appraisal KPIs".Objective)
                    {
                    }
                    column(DueDate_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Due Date")
                    {
                    }
                    column(MidYearAppraiseeAssesment_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Mid Year Appraisee Assesment")
                    {
                    }
                    column(MidYearAppraiseeComments_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Mid Year Appraisee Comments")
                    {
                    }
                    column(AppraiseeSelfRating_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Appraisee Self Rating")
                    {
                    }
                    column(AppraiserRating_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Appraiser Rating")
                    {
                    }
                    column(Agree_EmployeeAppraisalKPIs; "Employee Appraisal KPIs".Agree)
                    {
                    }
                    column(DisagreementComments_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Disagreement Comments")
                    {
                    }
                    column(EmployeeComments_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Employee Comments")
                    {
                    }
                    column(MidYearSupervisorAssesment_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Mid Year Supervisor Assesment")
                    {
                    }
                    column(MidYearSupervisorComments_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Mid Year Supervisor Comments")
                    {
                    }
                    column(EndYearSupervisorComments_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."End Year Supervisor Comments")
                    {
                    }
                    column(Weight_EmployeeAppraisalKPIs; "Employee Appraisal KPIs".Weight)
                    {
                    }
                    column(AppraiseeSelfRatingEx_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Appraisee Self Rating Ex")
                    {
                    }
                    column(AppraiserRatingEx_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Appraiser Rating Ex")
                    {
                    }
                    column(AgreeEx_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Agree Ex")
                    {
                    }
                    column(DisagreementCommentsEx_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Disagreement Comments Ex")
                    {
                    }
                    column(EmployeeCommentsEx_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Employee Comments Ex")
                    {
                    }
                    column(EndYearSupervisorCommentsE_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."End Year Supervisor Comments E")
                    {
                    }
                    column(OverviewManagerComments_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Overview Manager Comments")
                    {
                    }
                    column(KPIScore_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."KPI Score")
                    {
                    }
                }
            }
            dataitem("Employee Appraisal Competence"; "Employee Appraisal Competence")
            {
                DataItemLink = "Appraisal Code" = FIELD("Appraisal No"), "Employee Code" = FIELD("Employee No");
                column(LineNo_EmployeeAppraisalCompetence; "Employee Appraisal Competence"."Line No")
                {
                }
                column(AppraisalCode_EmployeeAppraisalCompetence; "Employee Appraisal Competence"."Appraisal Code")
                {
                }
                column(EmployeeCode_EmployeeAppraisalCompetence; "Employee Appraisal Competence"."Employee Code")
                {
                }
                column(Category_EmployeeAppraisalCompetence; "Employee Appraisal Competence".Category)
                {
                }
                dataitem("Employee Appraisal Behaviour"; "Employee Appraisal Behaviour")
                {
                    DataItemLink = "Category Line No" = FIELD("Line No"), "Employee No" = FIELD("Employee Code"), "Appraisal Code" = FIELD("Appraisal Code");
                    column(LineNo_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Line No")
                    {
                    }
                    column(CategoryLineNo_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Category Line No")
                    {
                    }
                    column(EmployeeNo_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Employee No")
                    {
                    }
                    column(AppraisalCode_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Appraisal Code")
                    {
                    }
                    column(BehaviourName_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Behaviour Name")
                    {
                    }
                    column(Applicable_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour".Applicable)
                    {
                    }
                    column(CurrentProficiencyLevel_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Current Proficiency Level")
                    {
                    }
                    column(ExpectedProficiencyLevel_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Expected Proficiency Level")
                    {
                    }
                    column(BehaviourDescription_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Behaviour Description")
                    {
                    }
                    column(SelfRating_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Self Rating")
                    {
                    }
                    column(AppraiserRating_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Appraiser Rating")
                    {
                    }
                    column(Peer1_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Peer 1")
                    {
                    }
                    column(Peer2_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Peer 2")
                    {
                    }
                    column(AgreedRating_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Agreed Rating")
                    {
                    }
                    column(OverallRemarks_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Overall Remarks")
                    {
                    }
                    column(AppraiseeRemark_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Appraisee Remark")
                    {
                    }
                    column(Peer1Remark_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Peer 1 Remark")
                    {
                    }
                    column(Peer2Remark_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Peer 2 Remark")
                    {
                    }
                }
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

