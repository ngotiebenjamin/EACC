table 52203479 "Employee Appraisal Behaviour"
{

    fields
    {
        field(1; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "Category Line No"; Integer)
        {
        }
        field(3; "Employee No"; Code[20])
        {
        }
        field(4; "Appraisal Code"; Code[20])
        {
        }
        field(5; "Behaviour Name"; Text[250])
        {
        }
        field(6; Applicable; Boolean)
        {
        }
        field(7; "Current Proficiency Level"; Text[30])
        {

            trigger OnLookup()
            begin
                /*AppraisalProficiencyLevels.Reset();
                IF PAGE.RUNMODAL(PAGE::"Appraisal Proficiency Level",AppraisalProficiencyLevels) = ACTION::LookupOK THEN
                  "Current Proficiency Level":=AppraisalProficiencyLevels.Level;*/

            end;
        }
        field(8; "Expected Proficiency Level"; Text[30])
        {

            trigger OnLookup()
            begin
                /*AppraisalProficiencyLevels.Reset();
                IF PAGE.RUNMODAL(PAGE::"Appraisal Proficiency Level",AppraisalProficiencyLevels) = ACTION::LookupOK THEN
                  "Expected Proficiency Level":=AppraisalProficiencyLevels.Level;*/

            end;
        }
        field(9; "Behaviour Description"; Text[250])
        {
        }
        field(10; "Self Rating"; Text[30])
        {

            trigger OnLookup()
            begin
                /*AppraisalRatings.Reset();
                IF PAGE.RUNMODAL(PAGE::"Appraisal Ratings",AppraisalRatings) = ACTION::LookupOK THEN
                  "Self Rating":=AppraisalRatings.Rating;*/

            end;
        }
        field(11; "Appraiser Rating"; Text[50])
        {

            trigger OnValidate()
            begin
                Rec.Modify(true);
                Commit;


                EmployeeAppraisalKRAs.SetAutoCalcFields("Agreed Rating");
                EmployeeAppraisalKRAs.Reset();
                EmployeeAppraisalKRAs.SetRange("Appraisal No", Rec."Appraisal Code");
                EmployeeAppraisalKRAs.SetRange("Not Applicable", false);
                if EmployeeAppraisalKRAs.FindSet then begin
                    repeat
                        TotalOverallRating += EmployeeAppraisalKRAs."Agreed Rating";
                    until EmployeeAppraisalKRAs.Next = 0;
                end;

                EmployeeAppraisalCompetence.SetAutoCalcFields("Overal Rating");
                EmployeeAppraisalCompetence.Reset();
                EmployeeAppraisalCompetence.SetRange("Appraisal Code", Rec."Appraisal Code");
                EmployeeAppraisalCompetence.SetRange("Employee Code", Rec."Employee No");
                if EmployeeAppraisalCompetence.FindSet then begin
                    repeat
                        CompetenceOverallRating += EmployeeAppraisalCompetence."Overal Rating";
                    until EmployeeAppraisalCompetence.Next = 0;
                end;

                HumanResourcesSetup.Get;
                KraPercentage := (HumanResourcesSetup."KRA Percentage" / 100) * TotalOverallRating;
                CompetencePercenatge := (HumanResourcesSetup."Competencies Percentage" / 100) * CompetenceOverallRating;

                CombinedRating := TotalOverallRating + CompetenceOverallRating;
                OverallRatingInteger := Round(CombinedRating, 0.01, '=');

                OverallRatingText := AppraisalManagement.GetAppraisalRating(CombinedRating,100);
                HumanResourcesSetup.Get();
                RatingForPassmark := AppraisalManagement.GetMinimumRateScore(HumanResourcesSetup."One Point Eligibility");
                if OverallRatingInteger > RatingForPassmark then begin
                    if AppraisalHeader.Get("Appraisal Code", "Employee No") then begin
                        if AppraisalHeader."New Employee" then begin
                            AppraisalHeader."Probation Recomended Action" := AppraisalHeader."Probation Recomended Action"::"Extend Probation";
                            AppraisalHeaderCopy.Reset();
                            AppraisalHeaderCopy.SetRange("Employee No", AppraisalHeader."Employee No");
                            AppraisalHeaderCopy.SetRange("Probation Recomended Action", AppraisalHeaderCopy."Probation Recomended Action"::"Extend Probation");
                            if AppraisalHeaderCopy.FindFirst() then
                                AppraisalHeader."Probation Recomended Action" := AppraisalHeader."Probation Recomended Action"::Terminate;
                        end;
                    //     if AppraisalHeader."Is Long Term" then begin
                    //         AppraisalHeader."Recomended Action" := AppraisalHeader."Recomended Action"::"Perfomance Improvement";
                    //         AppraisalHeader."Eligible for one point" := false;
                    //    // end;
                        if AppraisalHeader."Is Perfomance Improvement" then
                            AppraisalHeader."PIP Recomended Action" := AppraisalHeader."PIP Recomended Action"::"Extend PIP";
                        AppraisalHeader."Overall Score" := OverallRatingText + ' ' + ('Score-' + Format(Round(CombinedRating, 1, '=')));
                        AppraisalHeader.Modify(true);
                    end;
                end;
          
                if OverallRatingInteger <= RatingForPassmark then begin
                    if AppraisalHeader.Get("Appraisal Code", "Employee No") then begin
                        //AppraisalHeader."Probation Recomended Action" := AppraisalHeader."Probation Recomended Action"::Confirm;
                        // if AppraisalHeader."Is Long Term" then begin
                            AppraisalHeader."Recomended Action" := AppraisalHeader."Recomended Action"::" ";
                        //     AppraisalHeader."Eligible for one point" := true;
                        // end;
                        if AppraisalHeader."Is Perfomance Improvement" then
                            AppraisalHeader."PIP Recomended Action" := AppraisalHeader."PIP Recomended Action"::"End PIP";
                        AppraisalHeader."Overall Score" := OverallRatingText;
                        AppraisalHeader."End Year Score" := CombinedRating;
                        AppraisalHeader.Modify(true);
                    end;
                end;
            end;
        }
        field(12; "Peer 1"; Text[30])
        {

            trigger OnLookup()
            begin
                /*AppraisalRatings.Reset();
                IF PAGE.RUNMODAL(PAGE::"Appraisal Ratings",AppraisalRatings) = ACTION::LookupOK THEN
                  "Peer 1":=AppraisalRatings.Rating;*/

            end;
        }
        field(13; "Peer 2"; Text[30])
        {

            trigger OnLookup()
            begin
                /*AppraisalRatings.Reset();
                IF PAGE.RUNMODAL(PAGE::"Appraisal Ratings",AppraisalRatings) = ACTION::LookupOK THEN
                  "Peer 2":=AppraisalRatings.Rating;*/

            end;
        }
        field(14; "Agreed Rating"; Decimal)
        {
            trigger OnValidate()
            begin
                Rec.Validate("Behaviour Score",Rec."Agreed Rating");
                
            end;

        }
        field(15; "Overall Remarks"; Text[250])
        {
        }
        field(16; "Appraisee Remark"; Text[250])
        {
        }
        field(17; "Peer 1 Remark"; Text[100])
        {
        }
        field(18; "Peer 2 Remark"; Text[100])
        {
        }
        field(19; "Behaviour Score"; Decimal)
        {
            trigger OnValidate()
            begin
                Rec.Validate("Appraiser Rating", AppraisalManagement.GetAppraisalRating(Rec."Behaviour Score", Rec.Weight));
            end;
        }
        field(20; Weight; Decimal)
        {
            

            trigger OnValidate()
            begin
                TotalScore := 0;
                EmployeeAppraisalBehaviour.Reset();
                EmployeeAppraisalBehaviour.SetRange("Appraisal Code", Rec."Appraisal Code");
                EmployeeAppraisalBehaviour.SetRange("Category Line No", Rec."Category Line No");
                EmployeeAppraisalBehaviour.SetFilter("Line No", '<>%1', Rec."Line No");
                if EmployeeAppraisalBehaviour.FindSet then begin
                    repeat
                        TotalScore := TotalScore + EmployeeAppraisalBehaviour.Weight;
                    until EmployeeAppraisalBehaviour.Next = 0;
                end;
                TotalScore := TotalScore + Rec.Weight;

                EmployeeAppraisalCompetence.Reset();
                EmployeeAppraisalCompetence.SetRange("Appraisal Code", Rec."Appraisal Code");
                EmployeeAppraisalCompetence.SetRange("Line No", Rec."Category Line No");
                if EmployeeAppraisalCompetence.FindFirst() then
                    if TotalScore > EmployeeAppraisalCompetence."Maximum Weigth" then
                        Error('Total behavior Score %2  cannot be higher than the category score %1', EmployeeAppraisalCompetence."Maximum Weigth", TotalScore);
            end;
        }
        field(21; Agree; Enum "Agreement Scale")
        {
           Caption = 'Agreement'; 
        }
        field(22; "Disagreement Comments"; Text[250])
        {
            
        }
        field(23; "Mid Year Agreement"; Enum "Agreement Scale")
        {
            
        }
        field(24; "Mid Year Disagreement Comments"; Text[250])
        {
            
        }
        field(25; "Mid Year Score"; Decimal)
        {
            trigger OnValidate()
            begin
                Rec.Validate("Mid Year Supervisor Rating", AppraisalManagement.GetAppraisalRating("Mid Year Score", Rec.Weight));
            end;
        }
        field(26; "Mid Year Employee Rating"; Text[30])
        {
            
        }
        field(27; "Mid Year Supervisor Rating"; Text[30])
        {
            

            trigger OnValidate()
            begin
                Commit;
                Rec.Modify(true);
                EmployeeAppraisalKRAs.SetAutoCalcFields("Mid Year Score");
                EmployeeAppraisalKRAs.Reset();
                EmployeeAppraisalKRAs.SetRange("Appraisal No", Rec."Appraisal Code");
                EmployeeAppraisalKRAs.SetRange("Not Applicable", false);
                if EmployeeAppraisalKRAs.FindSet then begin
                    repeat
                        TotalOverallRating += EmployeeAppraisalKRAs."Mid Year Score";
                    until EmployeeAppraisalKRAs.Next = 0;
                end;

                EmployeeAppraisalCompetence.SetAutoCalcFields("Mid Year Overall Rating");
                EmployeeAppraisalCompetence.Reset();
                EmployeeAppraisalCompetence.SetRange("Appraisal Code", Rec."Appraisal Code");
                EmployeeAppraisalCompetence.SetRange("Employee Code", Rec."Employee No");
                if EmployeeAppraisalCompetence.FindSet then begin
                    repeat
                        CompetenceOverallRating += EmployeeAppraisalCompetence."Mid Year Overall Rating";
                    until EmployeeAppraisalCompetence.Next = 0;
                end;

                HumanResourcesSetup.Get;
                KraPercentage := (HumanResourcesSetup."KRA Percentage" / 100) * TotalOverallRating;
                CompetencePercenatge := (HumanResourcesSetup."Competencies Percentage" / 100) * CompetenceOverallRating;

                CombinedRating := TotalOverallRating + CompetenceOverallRating;


                OverallRatingText := AppraisalManagement.GetAppraisalRating(CombinedRating,100);


              
                if AppraisalHeader.Get("Appraisal Code", "Employee No") then begin
                        AppraisalHeader."Mid Year Score" := CombinedRating;
                        AppraisalHeader."Mid Year Overrall rating" := OverallRatingText;
                        AppraisalHeader.Modify(true);
                   
                end;
            end;
        }
        field(28; "Mid Year Employee Comments"; Text[250])
        {
            
        }
        field(29; "Mid Year Supervisor Comments"; Text[250])
        {
            
        }
        field(30;"Appraisee Score"; Decimal)
        {
            trigger OnValidate()
            begin
                Validate("Self Rating",AppraisalManagement.GetAppraisalRating("Appraisee Score",Rec.Weight));
            end;
        }
        field(32;"Mid Year Appraisee Score"; Decimal)
        {
            trigger OnValidate()
            begin
                Validate("Mid Year Employee Rating",AppraisalManagement.GetAppraisalRating("Mid Year Appraisee Score",Rec.Weight));
            end;
        }
        field(33;"Peer 1 Score"; Decimal)
        {
            trigger OnValidate()
            begin
                Validate("Peer 1",AppraisalManagement.GetAppraisalRating("Peer 1 Score",Rec.Weight));
            end;
        }
        field(34;"Peer 2 Score"; Decimal)
        {
            trigger OnValidate()
            begin
                Validate("Peer 2",AppraisalManagement.GetAppraisalRating("Peer 2 Score",Rec.Weight));
            end;
        }
    }

    keys
    {
        key(Key1; "Line No", "Category Line No", "Employee No", "Appraisal Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        AppraisalProficiencyLevels: Record "Appraisal Proficiency Levels";
        ScoreCards: Record "Score Cards";
        AppraisalRatings: Record "Appraisal Ratings";
        AppraisalPerfomance: Record "Appraisal Perfomance";
        EmployeeAppraisalKRAs: Record "Employee Appraisal KRAs";
        EmployeeAppraisalKPIs: Record "Employee Appraisal KPIs";
        TotalScore: Decimal;
        RatingAsInteger: Integer;
        TotalOverallRating: Decimal;
        OverallRatingText: Text;
        AppraisalHeader: Record "Appraisal Header";
        HumanResourcesSetup: Record "Human Resources Setup";
        RatingForCurrent: Integer;
        RatingForPassmark: Integer;
        OverallRatingInteger: Integer;
        EmployeeAppraisalCompetence: Record "Employee Appraisal Competence";
        CompetencePercenatge: Decimal;
        KraPercentage: Decimal;
        CompetenceOverallRating: Decimal;
        CombinedRating: Decimal;
        EmployeeAppraisalBehaviour: Record "Employee Appraisal Behaviour";
        AppraisalHeaderCopy: Record "Appraisal Header";
        AppraisalManagement: Codeunit "Hr Appraisal Management";

    local procedure IanGetRating(RatingParam: Decimal): Text
    begin
        AppraisalRatings.Reset();
        AppraisalRatings.SetCurrentKey("Line No");
        AppraisalRatings.SetAscending("Line No", true);
        if AppraisalRatings.FindFirst() then begin
            repeat
                if ((RatingParam >= AppraisalRatings."Lower Limit") and (RatingParam <= AppraisalRatings."Upper Limit")) then
                    exit(AppraisalRatings."Rating Description");
            until AppraisalRatings.Next = 0;
        end;
    end;
}

