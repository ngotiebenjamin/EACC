page 52203910 EmployeeAppraisalCompetenceAPI
{
    APIGroup = 'apiGroup';
    APIPublisher = 'publisherName';
    APIVersion = 'v4.0';
    ApplicationArea = All;
    Caption = 'employee Appraisal Competence API';
    DelayedInsert = true;
    EntityName = 'EmployeeAppraisalCompetence';
    EntitySetName = 'EmployeeAppraisalCompetence';
    PageType = API;
    SourceTable = "Employee Appraisal Competence";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(LineNo; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field(AppraisalCode; Rec."Appraisal Code")
                {
                    Applicationarea = all;
                }
                field(EmployeeCode; Rec."Employee Code")
                {
                    Applicationarea = all;
                }
                field(Category; Rec.Category)
                {
                    Applicationarea = all;
                }
                field(MaximumWeigth; Rec."Maximum Weigth")
                {
                    Applicationarea = all;
                }
                field(OveralRating; Rec."Overal Rating")
                {
                    Applicationarea = all;
                }
                field(TotalWeigth; Rec."Total Weigth")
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
            action(Behaviours)
            {
                Image = Add;
                ApplicationArea = all;
                RunObject = Page EmployeeAppraisalBehaviourAPI;
                RunPageLink = "Category Line No" = FIELD("Line No"),
                                  "Employee No" = FIELD("Employee Code"),
                                  "Appraisal Code" = FIELD("Appraisal Code");
            }

        }
    }
}
