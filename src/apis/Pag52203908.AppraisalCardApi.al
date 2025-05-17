page 52203908 "Appraisal Card Api"
{
    APIGroup = 'apiGroup';
    APIPublisher = 'publisherName';
    APIVersion = 'v4.0';
    ApplicationArea = All;
    Caption = 'appraisalCardApi';
    DelayedInsert = true;
    EntityName = 'Appraisal';
    EntitySetName = 'Appraisal';
    PageType = API;
    SourceTable = "Appraisal Header";

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(AppraisalNo; Rec."Appraisal No")
                {
                    Applicationarea = all;
                }
                field(EmployeeName; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field(EmployeeUserId; Rec."Employee User Id")
                {
                    Applicationarea = all;
                }
                field(LevelGrade; Rec."Level/Grade")
                {
                    Applicationarea = all;
                }
                field(JobTitle; Rec."Job Title")
                {
                    Applicationarea = all;
                }
                field(AppraisalPeriod; Rec."Appraisal Period")
                {
                    Applicationarea = all;
                }
                field(AppraisalStartDate; Rec."Appraisal Start Date")
                {
                    Applicationarea = all;
                }
                field(GoalSettingStartDate; Rec."Goal Setting Start Date")
                {
                    Applicationarea = all;
                }
                field(GoalSettingEndDate; Rec."Goal Setting End Date")
                {
                    Applicationarea = all;
                }
                field(MYStartDate; Rec."MY Start Date")
                {
                    Applicationarea = all;
                }
                field(MYEndDate; Rec."MY End Date")
                {
                    Applicationarea = all;
                }
                field(EYStartDate; Rec."EY Start Date")
                {
                    Applicationarea = all;
                }
                field(EYEndDate; Rec."EY End Date")
                {
                    Applicationarea = all;
                }
                field(SupervisorNo; Rec."Supervisor No")
                {
                    Applicationarea = all;
                }
                field(SupervisorName; Rec."Supervisor Name")
                {
                    Applicationarea = all;
                }
                field(SupervisorUserId; Rec."Supervisor User Id")
                {
                    Applicationarea = all;
                }
                field(OverviewManager; Rec."Supervisor Two")
                {
                    Applicationarea = all;
                }
                field(OverviewManagerName; Rec."Supervisor[2] Name")
                {
                    Applicationarea = all;
                }
                field(OverviewManagerUserID; Rec."Supervisor[2] UserID")
                {
                    Applicationarea = all;
                }
                field(OverViewManagerComments; Rec."Supervisor Two Comments")
                {
                    Applicationarea = all;
                }
                field(SupervisorOverallComments; Rec."Supervisor Overall Comments")
                {
                    Applicationarea = all;
                }
                field(OverallScore; Rec."Overall Score")
                {
                    Applicationarea = all;
                }
                field(SupervisorTwoRejectionComments; Rec."SupersorTwo Rejection Comments")
                {
                    Applicationarea = all;
                }
                field(SupervisorOneRejectionComments; Rec."Supervisor Rejection Comments")
                {
                    Applicationarea = all;
                }
                field(IsLongTerm; Rec."Is Long Term")
                {
                    Applicationarea = all;
                }
                field(OverviewMidYearComments; Rec."Supersor Two Mid Year Comments")
                {
                    Applicationarea = all;
                }
                field(LineManagerMidYearComments; Rec."SupervisorOne MidYear Comments")
                {
                    Applicationarea = all;
                }
                field(MidYearOverrallRating; Rec."Mid Year Overrall rating")
                {
                    Applicationarea = all;
                }
                field(MidYearEmployeeComment; Rec."Mid Year Employee Comment")
                {
                    Applicationarea = all;
                }
                field(EndYearEmployeeComment; Rec."End Year Employee Comment")
                {
                    Applicationarea = all;
                }
                field(AppraisalStatus; Rec."EY Appraisal Status")
                {
                    Applicationarea = all;
                }
            }
            group(Status)
            {
                field(EmployeeNo; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field(GoalSettingStatus; Rec."Goal Setting Status")
                {
                    Applicationarea = all;
                }
                field(MYAppraisalStatus; Rec."MY Appraisal Status")
                {
                    Applicationarea = all;
                }
                field(EYAppraisalStatus; Rec."EY Appraisal Status")
                {
                    Applicationarea = all;
                }
            }
            group(Control27)
            {
                ShowCaption = false;

                field(RecomendedAction; Rec."Recomended Action")
                {
                    Applicationarea = all;
                }
            }
            part(EmployeeAppraisalKRAs; "Employee Appraisal KRAs API")
            {
                EntityName = 'EmployeeAppraisalKRA';
                EntitySetName = 'EmployeeAppraisalKRA';
                SubPageLink = "Appraisal No" = FIELD("Appraisal No"),
                              "Employee No" = FIELD("Employee No");
            }
            part(EmployeeAppraisalCompetence; EmployeeAppraisalCompetenceAPI)
            {
                EntityName = 'EmployeeAppraisalCompetence';
                EntitySetName = 'EmployeeAppraisalCompetence';
                SubPageLink = "Appraisal Code" = FIELD("Appraisal No"),
                              "Employee Code" = FIELD("Employee No");
            }
            part(AreasofFurtherDevelopment; AreasofFurtherDevelopmentAPI)
            {
                EntityName = 'AreasOfFurtherDevelopment';
                EntitySetName = 'AreasOfFurtherDevelopment';
                SubPageLink = "Appraisal No." = FIELD("Appraisal No"),
                              "Employee No." = FIELD("Employee No");
            }
            part(WeaknessDevelopmentPlan; "Weakness Development Plan API")
            {
                EntityName = 'WeaknessDevelopmentPlan';
                EntitySetName = 'WeaknessDevelopmentPlan';
                SubPageLink = "Appraisal No." = FIELD("Appraisal No"),
                              "Employee No." = FIELD("Employee No");
            }
        }
    }
}
