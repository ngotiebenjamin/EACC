page 52203927 "Position Dimensions"
{
    ApplicationArea = All;
    Caption = 'Job Dimensions';
    PageType = ListPart;
    SourceTable = "Position Dimensions";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Job Id"; Rec."Job Id")
                {
                    ToolTip = 'Specifies the value of the Job Id field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Dimension Code"; Rec."Dimension Code")
                {
                    ToolTip = 'Specifies the value of the Dimension Code field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Dimension Name"; Rec."Dimension Name")
                {
                    ToolTip = 'Specifies the value of the Dimension Name field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Establishment; Rec.Establishment)
                {
                    ToolTip = 'Specifies the value of the Establishment field.', Comment = '%';
                    ApplicationArea = All;
                }
            }
        }
    }
    actions{
        area(Processing)
        {
            group("Actions")
            {
                action(Designations)
                {
                    ApplicationArea = All;
                    Caption = 'Designations';
                    Image = Design;
                    RunObject = page "Position Designations";
                    RunPageLink = "Job Id" = field("Job Id"), "Dimension Code" = field("Dimension Code");
                }
            }
        }
    }
}
