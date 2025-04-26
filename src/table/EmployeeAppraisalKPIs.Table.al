table 52203481 "Employee Appraisal KPIs"
{

    fields
    {
        field(1; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "KRA Line No"; Integer)
        {
        }
        field(3; "Appraisal No"; Code[20])
        {
        }
        field(4; "Employee No"; Code[20])
        {
        }
        field(5; Objective; Text[250])
        {
        }
        field(6; "Due Date"; Date)
        {
        }
        field(7; "Mid Year Appraisee Assesment"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Mid Year Appraisee Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(9; "Appraisee Self Rating"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(10; "Appraiser Rating"; Text[30])
        {
            DataClassification = CustomerContent;

            trigger OnLookup()
            begin
                AppraisalRatings.Reset();
                if PAGE.RunModal(PAGE::"Appraisal Ratings", AppraisalRatings) = ACTION::LookupOK then
                    "Appraiser Rating" := AppraisalRatings.Rating;
                Validate("Appraiser Rating");
            end;

            trigger OnValidate()
            begin
                if "Appraiser Rating" = '' then begin
                    "KPI Score" := 0;
                    exit;
                end;

                //Evaluate(RatingAsInteger, "Appraiser Rating");
                if AppraisalRatings.Get(RatingAsInteger) then begin
                    "KPI Score" := Round(Weight * (AppraisalRatings.Percentage / 100));
                end;

                Commit;
                // Agree:=TRUE;
                Rec.Modify(true);



                EmployeeAppraisalKRAs.SetAutoCalcFields("Agreed Rating");
                EmployeeAppraisalKRAs.Reset();
                EmployeeAppraisalKRAs.SetRange("Appraisal No", Rec."Appraisal No");
                if EmployeeAppraisalKRAs.FindSet then begin
                    repeat
                        EmployeeAppraisalKRAs.CalcFields("Agreed Rating");
                        TotalOverallRating += EmployeeAppraisalKRAs."Agreed Rating";
                    until EmployeeAppraisalKRAs.Next = 0;
                end;

                EmployeeAppraisalCompetence.SetAutoCalcFields("Overal Rating");
                EmployeeAppraisalCompetence.Reset();
                EmployeeAppraisalCompetence.SetRange("Appraisal Code", Rec."Appraisal No");
                EmployeeAppraisalCompetence.SetRange("Employee Code", Rec."Employee No");
                if EmployeeAppraisalCompetence.FindSet then begin
                    repeat
                        EmployeeAppraisalCompetence.CalcFields("Overal Rating");
                        CompetenceOverallRating += EmployeeAppraisalCompetence."Overal Rating";
                    until EmployeeAppraisalCompetence.Next = 0;
                end;

                HumanResourcesSetup.Get;
                KraPercentage := (HumanResourcesSetup."KRA Percentage" / 100) * TotalOverallRating;
                CompetencePercenatge := (HumanResourcesSetup."Competencies Percentage" / 100) * CompetenceOverallRating;

                CombinedRating := TotalOverallRating + CompetenceOverallRating;


                OverallRatingText := IanGetRating(Round(CombinedRating, 1, '='));


                HumanResourcesSetup.Get;
              //  Evaluate(RatingForPassmark, HumanResourcesSetup."One Point Eligibility");

                AppraisalRatings.Reset();
                AppraisalRatings.SetRange("Rating Description", OverallRatingText);
                if AppraisalRatings.FindFirst() then
                  //  Evaluate(OverallRatingInteger, AppraisalRatings.Rating);

                RatingForCurrent := 0;
                AppraisalRatings.Reset();
                AppraisalRatings.SetRange(Rating, Rec."Appraiser Rating");
                if AppraisalRatings.FindFirst() then
                  //  Evaluate(RatingForCurrent, AppraisalRatings.Rating);

                // ERROR(FORMAT(OverallRatingInteger));

                if OverallRatingInteger > RatingForPassmark then begin
                    if AppraisalHeader.Get("Appraisal No", "Employee No") then begin
                        if AppraisalHeader."New Employee" then begin
                            AppraisalHeader."Probation Recomended Action" := AppraisalHeader."Probation Recomended Action"::"Extend Probation";
                            AppraisalHeaderCopy.Reset();
                            AppraisalHeaderCopy.SetRange("Employee No", AppraisalHeader."Employee No");
                            AppraisalHeaderCopy.SetRange("Probation Recomended Action", AppraisalHeaderCopy."Probation Recomended Action"::"Extend Probation");
                            if AppraisalHeaderCopy.FindFirst() then
                                AppraisalHeader."Probation Recomended Action" := AppraisalHeader."Probation Recomended Action"::Terminate;
                            AppraisalHeader.Modify(true);
                        end;
                        if AppraisalHeader."Is Long Term" then begin
                            AppraisalHeader."Recomended Action" := AppraisalHeader."Recomended Action"::"Perfomance Improvement";
                            AppraisalHeader."Eligible for one point" := false;
                        end;
                        if AppraisalHeader."Is Perfomance Improvement" then
                            AppraisalHeader."PIP Recomended Action" := AppraisalHeader."PIP Recomended Action"::"Extend PIP";
                        AppraisalHeader."Overall Score" := OverallRatingText + ' ' + ('Score-' + Format(Round(CombinedRating, 1, '=')));
                        ;
                        AppraisalHeader.Modify(true);
                    end;
                end;


                if OverallRatingInteger <= RatingForPassmark then begin
                    if AppraisalHeader.Get("Appraisal No", "Employee No") then begin
                        AppraisalHeader."Probation Recomended Action" := AppraisalHeader."Probation Recomended Action"::Confirm;
                        if AppraisalHeader."Is Long Term" then begin
                            AppraisalHeader."Recomended Action" := AppraisalHeader."Recomended Action"::" ";
                            AppraisalHeader."Eligible for one point" := true;
                        end;
                        if AppraisalHeader."Is Perfomance Improvement" then
                            AppraisalHeader."PIP Recomended Action" := AppraisalHeader."PIP Recomended Action"::"End PIP";
                        AppraisalHeader."Overall Score" := OverallRatingText + ' ' + ('Score-' + Format(CombinedRating));
                        AppraisalHeader.Modify(true);
                    end;
                end;
            end;
        }
        field(11; Agree; Boolean)
        {
            DataClassification = CustomerContent;

            trigger OnLookup()
            begin
                // AppraisalRatings.Reset();
                // IF PAGE.RUNMODAL(PAGE::"Appraisal Ratings",AppraisalRatings) = ACTION::LookupOK THEN
                //  Agree:=AppraisalRatings.Rating;
            end;
        }
        field(12; "Disagreement Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(13; "Employee Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(14; "Mid Year Supervisor Assesment"; Text[30])
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Mid Year Supervisor Assesment" = '' then begin
                    "Mid Year Score" := 0;
                    exit;
                end;

               // Evaluate(RatingAsInteger, "Mid Year Supervisor Assesment");
                if AppraisalRatings.Get(RatingAsInteger) then begin
                    "Mid Year Score" := Round(Weight * (AppraisalRatings.Percentage / 100), 1, '=');
                end;

                Commit;
                Rec.Modify(true);



                EmployeeAppraisalKRAs.SetAutoCalcFields("Mid Year Score");
                EmployeeAppraisalKRAs.Reset();
                EmployeeAppraisalKRAs.SetRange("Appraisal No", Rec."Appraisal No");
                if EmployeeAppraisalKRAs.FindSet then begin
                    repeat
                        TotalOverallRating += EmployeeAppraisalKRAs."Mid Year Score";
                    until EmployeeAppraisalKRAs.Next = 0;
                end;

                EmployeeAppraisalCompetence.SetAutoCalcFields("Mid Year Overall Rating");
                EmployeeAppraisalCompetence.Reset();
                EmployeeAppraisalCompetence.SetRange("Appraisal Code", Rec."Appraisal No");
                EmployeeAppraisalCompetence.SetRange("Employee Code", Rec."Employee No");
                if EmployeeAppraisalCompetence.FindSet then begin
                    repeat
                        CompetenceOverallRating += EmployeeAppraisalCompetence."Mid Year Overall Rating";
                    until EmployeeAppraisalCompetence.Next = 0;
                end;

                HumanResourcesSetup.Get;
                KraPercentage := (HumanResourcesSetup."KRA Percentage" / 100) * TotalOverallRating;
                CompetencePercenatge := (HumanResourcesSetup."Competencies Percentage" / 100) * CompetenceOverallRating;

                CombinedRating := CompetenceOverallRating + TotalOverallRating;


                OverallRatingText := IanGetRating(CombinedRating);


                HumanResourcesSetup.Get;
                //Evaluate(RatingForPassmark, HumanResourcesSetup."One Point Eligibility");

                AppraisalRatings.Reset();
                AppraisalRatings.SetRange("Rating Description", OverallRatingText);
                if AppraisalRatings.FindFirst() then
                    //Evaluate(OverallRatingInteger, AppraisalRatings.Rating);

                RatingForCurrent := 0;
                AppraisalRatings.Reset();
                AppraisalRatings.SetRange(Rating, Rec."Appraiser Rating");
                if AppraisalRatings.FindFirst() then
                    //Evaluate(RatingForCurrent, AppraisalRatings.Rating);

                // ERROR(FORMAT(OverallRatingInteger));

                if AppraisalHeader.Get("Appraisal No", "Employee No") then begin
                    if AppraisalHeader."Is Long Term" then begin
                        AppraisalHeader."Mid Year Overrall rating" := OverallRatingText + ' ' + ('Score-' + Format(CombinedRating));
                        AppraisalHeader.Modify(true);
                    end;
                end;
            end;
        }
        field(15; "Mid Year Supervisor Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(16; "End Year Supervisor Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(17; Weight; Decimal)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                // TotalScore:=0;
                // EmployeeAppraisalKPIs.Reset();
                // EmployeeAppraisalKPIs.SETRANGE("Appraisal No",Rec."Appraisal No");
                // EmployeeAppraisalKPIs.SETRANGE("Employee No",Rec."Employee No");
                // EmployeeAppraisalKPIs.SETRANGE("KRA Line No",Rec."KRA Line No");
                // IF EmployeeAppraisalKPIs.FINDSET THEN
                //  BEGIN
                //    EmployeeAppraisalKPIs.CALCSUMS(Weight);
                //    TotalScore:=EmployeeAppraisalKPIs.Weight;
                //  END;
                //
                //
                // EmployeeAppraisalKRAs.Reset();
                // EmployeeAppraisalKRAs.SETRANGE("Appraisal No",Rec."Appraisal No");
                // EmployeeAppraisalKRAs.SETRANGE("Line No",Rec."KRA Line No");
                // IF EmployeeAppraisalKRAs.FindFirst() then
                // IF TotalScore>EmployeeAppraisalKRAs."Maximum Weight" THEN
                //   ERROR('Score cannot be higher than %1',EmployeeAppraisalKRAs."Maximum Weight");
            end;
        }
        field(18; "Appraisee Self Rating Ex"; Text[30])
        {
            DataClassification = CustomerContent;

            trigger OnLookup()
            begin
                AppraisalRatings.Reset();
                if PAGE.RunModal(PAGE::"Appraisal Ratings", AppraisalRatings) = ACTION::LookupOK then
                    "Appraisee Self Rating" := AppraisalRatings.Rating;
            end;
        }
        field(19; "Appraiser Rating Ex"; Text[30])
        {
            DataClassification = CustomerContent;

            trigger OnLookup()
            begin
                AppraisalRatings.Reset();
                if PAGE.RunModal(PAGE::"Appraisal Ratings", AppraisalRatings) = ACTION::LookupOK then
                    "Appraiser Rating" := AppraisalRatings.Rating;
            end;
        }
        field(20; "Agree Ex"; Boolean)
        {
            DataClassification = CustomerContent;

            trigger OnLookup()
            begin
                // AppraisalRatings.Reset();
                // IF PAGE.RUNMODAL(PAGE::"Appraisal Ratings",AppraisalRatings) = ACTION::LookupOK THEN
                //  Agree:=AppraisalRatings.Rating;
            end;
        }
        field(21; "Disagreement Comments Ex"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(22; "Employee Comments Ex"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(23; "End Year Supervisor Comments E"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(24; "Overview Manager Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(25; "KPI Score"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(26; "Move To PIP"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(27; Target; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(29; "Non Achievement Reasons"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(30; "Target Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Achieved,Not Achieved,In Progress';
            OptionMembers = Achieved,"Not Achieved","In Progress";
        }
        field(31; "Mid Year Agreement"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(32; "Mid Year Disagreement Comment"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(33; "Mid Year Score"; Decimal)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Line No", "Appraisal No", "Employee No", "KRA Line No")
        {
        }
    }

    fieldgroups
    {
    }
    trigger OnInsert()
    var
    KPI: Record "Employee Appraisal KPIs";
    begin
        KPI.Reset();
        KPI.SetRange("Appraisal No",Rec."Appraisal No");
        KPI.SetRange("Employee No",Rec."Employee No");
        KPI.SetRange("KRA Line No", Rec."KRA Line No");
        if KPI.FindLast() then
        Rec."Line No" := KPI."Line No" +1;
    end;

    var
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
        AppraisalHeaderCopy: Record "Appraisal Header";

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

