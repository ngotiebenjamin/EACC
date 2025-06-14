report 52203429 "Appraisal Summary"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Appraisal Summary.rdl';
    ProcessingOnly = false;

    dataset
    {
        dataitem("Appraisal Header"; "Appraisal Header")
        {
            RequestFilterFields = "Employee No", "Global Dimension 2 Code";
             column(CompanyPicture; CompanyInfo.Picture)
            {

            }
            column(CompanyAddress1; CompanyAddr[1])
            {
            }
            column(CompanyAddress2; CompanyAddr[2])
            {
            }
            column(CompanyAddress3; CompanyAddr[3])
            {
            }
            column(CompanyAddress4; CompanyAddr[4])
            {
            }
            column(CompanyAddress5; CompanyAddr[5])
            {
            }
            column(CompanyAddress6; CompanyAddr[6])
            {
            }
            column(CompanyAddress7; CompanyAddr[7])
            {
            }
            column(CompanyAddress8; CompanyAddr[8])
            {
            }
             column(MidYearAvailable; MidYearAvailable)
            {
            }
           
            column(AppliedFilters; AppliedFilters)
            {
            }
            column(ObjectiveSubmition_AppraisalHeader; "Appraisal Header"."Objective Submition")
            {
            }
            column(ObjectiveLineApproval_AppraisalHeader; "Appraisal Header"."Objective Line Approval")
            {
            }
            column(ObjectiveOverviewApproval_AppraisalHeader; "Appraisal Header"."Objective SupersorTwo Approval")
            {
            }
            column(MidYearSubmition_AppraisalHeader; "Appraisal Header"."Mid Year Submition")
            {
            }
            column(MidYearLineApproval_AppraisalHeader; "Appraisal Header"."Mid Year Line Approval")
            {
            }
            column(MidYearOverviewApproval_AppraisalHeader; "Appraisal Header"."Mid Year Supersor Two Approval")
            {
            }
            column(EndYearSubmition_AppraisalHeader; "Appraisal Header"."End Year Submition")
            {
            }
            column(EndYearLineApproval_AppraisalHeader; "Appraisal Header"."End Year Line Approval")
            {
            }
            column(EndYearOverviewApproval_AppraisalHeader; "Appraisal Header"."End Year Supersor Two Approval")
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
            column(OverviewManager_AppraisalHeader; "Appraisal Header"."Supervisor Two")
            {
            }
            column(ActionToImplement_AppraisalHeader; "Appraisal Header"."Action To Implement")
            {
            }
            column(OverviewManagerName_AppraisalHeader; "Appraisal Header"."Supervisor[2] Name")
            {
            }
            column(OverviewManagerUserID_AppraisalHeader; "Appraisal Header"."Supervisor[2] UserID")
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
            column(OverViewManagerComments_AppraisalHeader; "Appraisal Header"."Supervisor Two Comments")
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
            column(OverviewRejectionComments_AppraisalHeader; "Appraisal Header"."SupersorTwo Rejection Comments")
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
            column(OverviewMidYearComments_AppraisalHeader; "Appraisal Header"."Supersor Two Mid Year Comments")
            {
            }
            column(MidYearOverrallrating_AppraisalHeader; "Appraisal Header"."Mid Year Overrall rating")
            {
            }
            column(LineManagerMidYearComments_AppraisalHeader; "Appraisal Header"."SupervisorOne MidYear Comments")
            {
            }
           
            dataitem(Employee; Employee)
            {
                DataItemLink = "No." = FIELD("Employee No");
                column(DivisionName_Employee; Employee."Division Name")
                {
                }
                column(DepartmentName_Employee; Employee."Department Name")
                {
                }
            }
            dataitem("Employee Appraisal KRAs"; "Employee Appraisal KRAs")
            {
                DataItemLink = "Appraisal No" = FIELD("Appraisal No"), "Employee No" = FIELD("Employee No");
                PrintOnlyIfDetail = true;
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
                column(MidYearScore_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."Mid Year Score")
                {
                }
                column(MidYearOverallRating_EmployeeAppraisalKRAs; "Employee Appraisal KRAs"."Mid Year Overall Rating")
                {
                }
                dataitem("Employee Appraisal KPIs"; "Employee Appraisal KPIs")
                {
                    DataItemLink = "KRA Line No" = FIELD("Line No"), "Appraisal No" = FIELD("Appraisal No"), "Employee No" = FIELD("Employee No");
                    column(Target_EmployeeAppraisalKPIs; "Employee Appraisal KPIs".Target)
                    {
                    }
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
                    column(Agree_EmployeeAppraisalKPIs; "Employee Appraisal KPIs".Agreement)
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
                    column(OverviewManagerComments_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Supervisor[2] Comments")
                    {
                    }
                    column(KPIScore_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."KPI Score")
                    {
                    }
                    column(MoveToPIP_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Move To PIP")
                    {
                    }
                    column(NonAchievementReasons_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Non Achievement Reasons")
                    {
                    }
                    column(TargetStatus_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Target Status")
                    {
                    }
                    column(MidYearAgreement_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Mid Year Agreement")
                    {
                    }
                    column(MidYearDisagreementComment_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Mid Year Disagreement Comment")
                    {
                    }
                    column(MidYearScore_EmployeeAppraisalKPIs; "Employee Appraisal KPIs"."Mid Year Score")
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
                column(MaximumWeigth_EmployeeAppraisalCompetence; "Employee Appraisal Competence"."Maximum Weigth")
                {
                }
                column(OveralRating_EmployeeAppraisalCompetence; "Employee Appraisal Competence"."Overal Rating")
                {
                }
                column(TotalWeigth_EmployeeAppraisalCompetence; "Employee Appraisal Competence"."Total Weigth")
                {
                }
                column(MidYearOverallRating_EmployeeAppraisalCompetence; "Employee Appraisal Competence"."Mid Year Overall Rating")
                {
                }
                dataitem("Employee Appraisal Behaviour"; "Employee Appraisal Behaviour")
                {
                    DataItemLink = "Category Line No" = FIELD("Line No"), "Appraisal Code" = FIELD("Appraisal Code"), "Employee No" = FIELD("Employee Code");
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
                    column(BehaviourScore_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Behaviour Score")
                    {
                    }
                    column(Weight_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour".Weight)
                    {
                    }
                    column(Agree_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour".Agree)
                    {
                    }
                    column(DisagreementComments_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Disagreement Comments")
                    {
                    }
                    column(MidYearAgreement_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Mid Year Agreement")
                    {
                    }
                    column(MidYearDisagreementComments_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Mid Year Disagreement Comments")
                    {
                    }
                    column(MidYearScore_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Mid Year Score")
                    {
                    }
                    column(MidYearEmployeeRating_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Mid Year Employee Rating")
                    {
                    }
                    column(MidYearSupervisorRating_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Mid Year Supervisor Rating")
                    {
                    }
                    column(MidYearEmployeeComments_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Mid Year Employee Comments")
                    {
                    }
                    column(MidYearSupervisorComments_EmployeeAppraisalBehaviour; "Employee Appraisal Behaviour"."Mid Year Supervisor Comments")
                    {
                    }
                }
            }
            dataitem("Weakness Development Plan"; "Weakness Development Plan")
            {
                DataItemLink = "Appraisal No." = FIELD("Appraisal No");
                column(LineNo_WeaknessDevelopmentPlan; "Weakness Development Plan"."Line No.")
                {
                }
                column(AppraisalNo_WeaknessDevelopmentPlan; "Weakness Development Plan"."Appraisal No.")
                {
                }
                column(EmployeeNo_WeaknessDevelopmentPlan; "Weakness Development Plan"."Employee No.")
                {
                }
                column(DevelopmentPlan_WeaknessDevelopmentPlan; "Weakness Development Plan"."Development Plan")
                {
                }
                column(WekanessLineNo_WeaknessDevelopmentPlan; "Weakness Development Plan"."Wekaness Line No.")
                {
                }
                column(TrainingCategory_WeaknessDevelopmentPlan; "Weakness Development Plan"."Training Category")
                {
                }
                column(ProposedTrainer_WeaknessDevelopmentPlan; "Weakness Development Plan"."Proposed Trainer")
                {
                }
                column(TrainingNeedDescription_WeaknessDevelopmentPlan; "Weakness Development Plan"."Training Need Description")
                {
                }
                column(EstimatedCost_WeaknessDevelopmentPlan; "Weakness Development Plan"."Estimated Cost")
                {
                }
                column(TrainingDescription_WeaknessDevelopmentPlan; "Weakness Development Plan"."Training Description")
                {
                }
                column(TrainingType_WeaknessDevelopmentPlan; "Weakness Development Plan"."Training Type")
                {
                }
            }
            dataitem("Areas of Further Development"; "Areas of Further Development")
            {
                DataItemLink = "Appraisal No." = FIELD("Appraisal No"), "Employee No." = FIELD("Employee No");
                column(LineNo_AreasofFurtherDevelopment; "Areas of Further Development"."Line No.")
                {
                }
                column(AppraisalNo_AreasofFurtherDevelopment; "Areas of Further Development"."Appraisal No.")
                {
                }
                column(EmployeeNo_AreasofFurtherDevelopment; "Areas of Further Development"."Employee No.")
                {
                }
                column(Weakness_AreasofFurtherDevelopment; "Areas of Further Development".Weakness)
                {
                }
                column(TrainingNeeded_AreasofFurtherDevelopment; "Areas of Further Development"."Training Needed")
                {
                }
                column(SupportNeeded_AreasofFurtherDevelopment; "Areas of Further Development"."Support Needed")
                {
                }
                column(StatusComment_AreasofFurtherDevelopment; "Areas of Further Development"."Status Comment")
                {
                }
            }
            trigger OnAfterGetRecord()
            begin
                MidYearAvailable := false;
                if AppraisalPeriod.Get("Appraisal Header"."Appraisal Period") then begin
                    if AppraisalPeriod."Appraisal Frequency" = AppraisalPeriod."Appraisal Frequency"::"Bi-Annually" then
                        MidYearAvailable := true;
                end;
            end;

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
                AppliedFilters := "Appraisal Header".GetFilters;
                if AppliedFilters = '' then
                    AppliedFilters := 'None';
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
  trigger OnPreReport()
       var
    begin
        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetup.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
    end;
    var
        CompanyInformation: Record "Company Information";
        AppliedFilters: Text;
        MidYearAvailable: Boolean;
        AppraisalPeriod: Record "Appraisal Calender";
        ResponsibilityCenter: Record "Responsibility Center";
        CompanyInfo: Record "Company Information";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
}

