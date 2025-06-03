page 52203870 "Application Sychometric Quiz"
{
    ApplicationArea = All;
    Caption = 'Application psychometric Quiz';
    PageType = ListPart;
    SourceTable = "Application Sychometric Quiz";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Job Application No."; Rec."Job Application No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Job Application No. field.', Comment = '%';
                }
                field(Question; Rec.Question)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Question field.', Comment = '%';
                }
                field(Answer; Rec.Answer)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Answer field.', Comment = '%';
                    trigger OnDrillDown()
                    var
                        SychometricQuestionAnswer: Record "Sychometric Question Answer";
                    begin
                        SychometricQuestionAnswer.Reset();
                        SychometricQuestionAnswer.SetRange(Question, Rec.Question);
                        if Page.RunModal(Page::"Sychometric Question Answers", SychometricQuestionAnswer) = ACTION::LookupOK then begin
                            Rec.Answer := SychometricQuestionAnswer.Answer;
                        end;
                    end;
                }
                // field("Line No."; Rec."Line No")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the value of the Line No. field.', Comment = '%';
                // }
            }
        }
    }
}
