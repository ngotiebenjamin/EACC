page 52203912 "Weakness Development Plan API"
{
    APIGroup = 'apiGroup';
    APIPublisher = 'publisherName';
    APIVersion = 'v4.0';
    ApplicationArea = All;
    Caption = 'weaknessDevelopmentPlanAPI';
    DelayedInsert = true;
    EntityName = 'WeaknessDevelopmentPlan';
    EntitySetName = 'WeaknessDevelopmentPlan';
    PageType = API;
    SourceTable = "Weakness Development Plan";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                 field(LineNo; Rec."Line No.")
                {
                    Applicationarea = all;
                }
                field(AppraisalNo; Rec."Appraisal No.")
                {
                    Applicationarea = all;
                }
                field(EmployeeNo; Rec."Employee No.")
                {
                    Applicationarea = all;
                }
                field(DevelopmentPlan; Rec."Development Plan")
                {
                    Applicationarea = all;
                }
                field(WeaknessLineNo; Rec."Wekaness Line No.")
                {
                    Applicationarea = all;
                }
                field(TrainingCategory; Rec."Training Category")
                {
                    Applicationarea = all;
                }
                field(ProposedTrainer; Rec."Proposed Trainer")
                {
                    Applicationarea = all;
                }
                field(TrainingNeedDescription; Rec."Training Need Description")
                {
                    Applicationarea = all;
                }
                field(Course; rec.Course)
                {
                    Applicationarea = all;
                }
                field(TotalCost; Rec."Total Cost")
                {
                    Applicationarea = all;
                }
            }
        }
    }
}
