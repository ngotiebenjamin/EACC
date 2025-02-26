table 52203508 "Employee Induction Questions"
{

    fields
    {
        field(1; "Induction No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(4; Question; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(5; Answer; Text[250])
        {
            DataClassification = CustomerContent;

            trigger OnLookup()
            begin
                InductionQuestionAnswers.Reset();
                InductionQuestionAnswers.SetRange("Question Line No", Rec."Question Line No");
                if PAGE.RunModal(PAGE::"Induction Question Answers", InductionQuestionAnswers) = ACTION::LookupOK then
                    Answer := InductionQuestionAnswers.Answer;
            end;

            trigger OnValidate()
            begin
                InductionQuestionAnswers.Reset();
                InductionQuestionAnswers.SetRange("Question Line No", Rec."Question Line No");
                InductionQuestionAnswers.SetRange(Answer, Rec.Answer);
                if InductionQuestionAnswers.FindFirst() then
                    "Answer Line No" := InductionQuestionAnswers."Line No";

                if Answer = "Preferred Answer" then
                    Pass := true
                else
                    Pass := false;
            end;
        }
        field(6; "Question Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Answer Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(8; "Preferred Answer"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(9; Mark; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(10; Pass; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Induction No", "Employee No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        InductionQuestionAnswers: Record "Induction Question Answers";
}

