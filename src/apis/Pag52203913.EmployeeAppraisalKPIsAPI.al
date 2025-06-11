page 52203913 "Employee Appraisal KPIs API"
{
    APIGroup = 'apiGroup';
    APIPublisher = 'publisherName';
    APIVersion = 'v4.0';
    ApplicationArea = All;
    Caption = 'employeeAppraisalKPIsAPI';
    DelayedInsert = true;
    EntityName = 'EmployeeAppraisalKPI';
    EntitySetName = 'EmployeeAppraisalKPI';
    PageType = API;
    SourceTable = "Employee Appraisal KPIs";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                 field(AppraisalNo; Rec."Appraisal No")
                {
                    Applicationarea = all;
                }
                field(EmployeeNo; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field(Objective; Rec.Objective)
                {
                    Applicationarea = all;
                }
                field(Weight; Rec.Weight)
                {
                    Applicationarea = all;
                }
                field(MidYearAppraiseeAssesment; Rec."Mid Year Appraisee Assesment")
                {
                    Applicationarea = all;
                }
                field(MidYearAppraiseeComments; Rec."Mid Year Appraisee Comments")
                {
                    Applicationarea = all;
                }
                field(MidYearSupervisorAssesment; Rec."Mid Year Supervisor Assesment")
                {
                    Applicationarea = all;
                }
                field(MidYearSupervisorComments; Rec."Mid Year Supervisor Comments")
                {
                    Applicationarea = all;
                }
                field(AppraiseeSelfRating; Rec."Appraisee Self Rating")
                {
                    Applicationarea = all;
                }
                field(EmployeeComments; Rec."Employee Comments")
                {
                    Applicationarea = all;
                }
                field(AppraiserRating; Rec."Appraiser Rating")
                {
                    Applicationarea = all;
                }
                field(EndYearSupervisorComments; Rec."End Year Supervisor Comments")
                {
                    Applicationarea = all;
                }
                field(Agree; Rec.Agreement)
                {
                    Applicationarea = all;
                }
                field(DisagreementComments; Rec."Disagreement Comments")
                {
                    Applicationarea = all;
                }
                field(KRALineNo; Rec."KRA Line No")
                {
                    Applicationarea = all;
                }
                field(LineNo; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field(DueDate; Rec."Due Date")
                {
                    Applicationarea = all;
                }
                field(MoveToPIP; Rec."Move To PIP")
                {
                    Applicationarea = all;
                }
                field(Target; Rec.Target)
                {
                    Applicationarea = all;
                }
                field(NonAchievementReasons; Rec."Non Achievement Reasons")
                {
                    Applicationarea = all;
                }
                field(TargetStatus; Rec."Target Status")
                {
                    Applicationarea = all;
                }
                field(MidYearAgreement; Rec."Mid Year Agreement")
                {
                    Applicationarea = all;
                }
                field(MidYearDisagreementComment; Rec."Mid Year Disagreement Comment")
                {
                    Applicationarea = all;
                }
            }
        }
    }
}
