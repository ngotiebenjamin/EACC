table 52203563 "Induction Questions"
{

    fields
    {
        field(1; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(2; Question; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(3; Answer; Text[250])
        {
            DataClassification = CustomerContent;

            trigger OnLookup()
            begin
                InductionQuestionAnswers.Reset();
                InductionQuestionAnswers.SetRange("Question Line No", "Line No");
                if PAGE.RunModal(PAGE::"Induction Question Answers", InductionQuestionAnswers) = ACTION::LookupOK then
                    Answer := InductionQuestionAnswers.Answer;
            end;
        }
    }

    keys
    {
        key(Key1; "Line No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        InductionQuestionAnswers: Record "Induction Question Answers";
}

