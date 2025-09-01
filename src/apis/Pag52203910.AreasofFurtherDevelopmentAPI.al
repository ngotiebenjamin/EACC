page 52203910 AreasofFurtherDevelopmentAPI
{
    APIGroup = 'apiGroup';
    APIPublisher = 'publisherName';
    APIVersion = 'v4.0';
    ApplicationArea = All;
    Caption = 'areasofFurtherDevelopmentAPI';
    DelayedInsert = true;
    EntityName = 'AreasOfFurtherDevelopment';
    EntitySetName = 'AreasOfFurtherDevelopment';
    PageType = API;
    SourceTable = "Areas of Further Development";
    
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
                field(Weakness; rec.Weakness)
                {
                    Applicationarea = all;
                }
                field(TrainingNeeded; Rec."Training Needed")
                {
                    Applicationarea = all;
                }
                field(SupportNeeded; Rec."Support Needed")
                {
                    Applicationarea = all;
                }
                field(StatusComment; Rec."Status Comment")
                {
                    Applicationarea = all;
                }
            }
        }
    }
}
