page 52203983 "HR Requisition Details"
{
    ApplicationArea = All;
    Caption = 'HR Requisition Details';
    PageType = ListPart;
    SourceTable = "Job Requisition";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Requisition No"; Rec."Requisition No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Requisition No field.', Comment = '%';
                }
                field("Advert No."; Rec."Advert No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Advert No. field.', Comment = '%';
                }
                field("Reference No"; Rec."Reference No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Reference No field.', Comment = '%';
                }
                field("Job Id"; Rec."Job Id")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Job Id field.', Comment = '%';
                }
                field("Job Description"; Rec."Job Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Job Description field.', Comment = '%';
                }
                field(Vacancies; Rec.Vacancies)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vacancies field.', Comment = '%';
                }
                field("No Posts"; Rec."No Posts")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No Posts field.', Comment = '%';
                }
                field("Role Description"; Rec."Role Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Role Description field.', Comment = '%';
                }
                field("Requisition Est. Cost Per Post";Rec."Requisition Est. Cost Per Post")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Requisition Est. Cost Per Post field.', Comment = '%';
                }
                field("Requisition Est. Total Cost"; Rec."Requisition Est. Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Requisition Est. Total Cost field.', Comment = '%';
                }
            }
        }
    }
}
