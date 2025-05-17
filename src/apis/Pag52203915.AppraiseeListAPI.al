page 52203915 "Appraisal List API"
{
    APIGroup = 'apiGroup';
    APIPublisher = 'publisherName';
    APIVersion = 'v4.0';
    ApplicationArea = All;
    Caption = 'appraisalListAPI';
    DelayedInsert = true;
    EntityName = 'entityName';
    EntitySetName = 'entitySetName';
    PageType = API;
    SourceTable = "Appraisal Header";
    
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
                field("EmployeeNo"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("EmployeeName"; Rec."Employee Name")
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
                field(AppraisalEndDate; Rec."Appraisal End Date")
                {
                    Applicationarea = all;
                }
                field(MidYearOverviewApproval; Rec."Mid Year Supersor Two Approval")
                {
                    Applicationarea = all;
                }
            }
        }
    }
}
