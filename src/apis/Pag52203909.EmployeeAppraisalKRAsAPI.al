page 52203909 "Employee Appraisal KRAs API"
{
    APIGroup = 'apiGroup';
    APIPublisher = 'publisherName';
    APIVersion = 'v4.0';
    ApplicationArea = All;
    Caption = 'Employee Appraisal KRAs API';
    DelayedInsert = true;
    EntityName = 'EmployeeAppraisalKRA';
    EntitySetName = 'EmployeeAppraisalKRA';
    PageType = API;
    SourceTable = "Employee Appraisal KRAs";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(LineNo; Rec."Line No")
                {
                    Editable = false;
                    
                }
                field(AppraisalNo; Rec."Appraisal No")
                {
                    Applicationarea = all;
                    
                }
                field(EmployeeNo; Rec."Employee No")
                {
                    Applicationarea = all;
                    
                }
                field(KRA; Rec.KRA)
                {
                    Applicationarea = all;
                }
                field(OverallRating; Rec."Agreed Rating")
                {
                    Editable = false;
                }
                field(MoveToPIP; Rec."Move To PIP")
                {
                    Applicationarea = all;
                }
                field(MaximumWeight; Rec."Maximum Weight")
                {
                    Applicationarea = all;
                }
                field(TotalWeight; Rec."Total Weigth")
                {
                    Applicationarea = all;
                }
                field(MidYearOverallRating; Rec."Mid Year Overall Rating")
                {
                    Applicationarea = all;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            group("KPI's")
            {
                action(KPIs)
                {
                    Image = Add;
                    ApplicationArea = all;
                    RunObject = Page "Employee Appraisal KPIs API";
                    RunPageLink = "KRA Line No" = FIELD("Line No"),
                                  "Appraisal No" = FIELD("Appraisal No"),
                                  "Employee No" = FIELD("Employee No");
                }
                
            }
        }
    }
}
