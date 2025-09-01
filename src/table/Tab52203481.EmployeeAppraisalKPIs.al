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

        }
        field(8; "Mid Year Appraisee Comments"; Text[250])
        {

        }
        field(9; "Appraisee Self Rating"; Text[30])
        {

        }
        field(10; "Appraiser Rating"; Text[30])
        {


            trigger OnLookup()
            begin
                AppraisalRatings.Reset();
                if PAGE.RunModal(PAGE::"Appraisal Ratings", AppraisalRatings) = ACTION::LookupOK then
                    "Appraiser Rating" := AppraisalRatings.Rating;
                Validate("Appraiser Rating");
            end;

            trigger OnValidate()
            begin
                // if "Appraiser Rating" = '' then begin
                //     "KPI Score" := 0;
                //     exit;
                // end;

                //Evaluate(RatingAsInteger, "Appraiser Rating");
                // if AppraisalRatings.Get(RatingAsInteger) then begin
                //     "KPI Score" := Round(Weight * (AppraisalRatings.Percentage / 100));
                // end;

                // Commit;
                // Agree:=TRUE;
                //Rec.Modify(true);


                TotalOverallRating := 0;
                EmployeeAppraisalKRAs.SetLoadFields("Appraisal No", "Agreed Rating");
                EmployeeAppraisalKRAs.SetAutoCalcFields("Agreed Rating");
                EmployeeAppraisalKRAs.Reset();
                EmployeeAppraisalKRAs.SetRange("Appraisal No", Rec."Appraisal No");
                EmployeeAppraisalKRAs.SetRange(Applicable, true);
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
                OverallRatingInteger := Round(CombinedRating, 0.01, '=');

                OverallRatingText := AppraisalManagement.GetAppraisalRating(CombinedRating, 100);
                // ERROR(FORMAT(OverallRatingInteger));
                HumanResourcesSetup.Get();
                RatingForPassmark := AppraisalManagement.GetMinimumRateScore(HumanResourcesSetup."One Point Eligibility");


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
                        // if AppraisalHeader."Is Long Term" then begin
                        AppraisalHeader."Recomended Action" := AppraisalHeader."Recomended Action"::"Perfomance Improvement";
                        AppraisalHeader."Eligible for one point" := false;
                        //end;
                        if AppraisalHeader."Is Perfomance Improvement" then
                            AppraisalHeader."PIP Recomended Action" := AppraisalHeader."PIP Recomended Action"::"Extend PIP";
                        AppraisalHeader."Overall Score" := OverallRatingText;
                        AppraisalHeader."End Year Score" := CombinedRating;
                        AppraisalHeader.Modify(true);
                    end;
                end;


                if OverallRatingInteger <= RatingForPassmark then begin
                    if AppraisalHeader.Get("Appraisal No", "Employee No") then begin
                        AppraisalHeader."Probation Recomended Action" := AppraisalHeader."Probation Recomended Action"::Confirm;
                        // if AppraisalHeader."Is Long Term" then begin
                        AppraisalHeader."Recomended Action" := AppraisalHeader."Recomended Action"::" ";
                        AppraisalHeader."Eligible for one point" := true;
                        //end;
                        if AppraisalHeader."Is Perfomance Improvement" then
                            AppraisalHeader."PIP Recomended Action" := AppraisalHeader."PIP Recomended Action"::"End PIP";
                        AppraisalHeader."Overall Score" := OverallRatingText;
                        AppraisalHeader."End Year Score" := CombinedRating;
                        AppraisalHeader.Modify(true);
                    end;
                end;
            end;
        }
        field(11; Agreement; Enum "Agreement Scale")
        {


            trigger OnLookup()
            begin
                // AppraisalRatings.Reset();
                // IF PAGE.RUNMODAL(PAGE::"Appraisal Ratings",AppraisalRatings) = ACTION::LookupOK THEN
                //  Agree:=AppraisalRatings.Rating;
            end;
        }
        field(12; "Disagreement Comments"; Text[250])
        {

        }
        field(13; "Employee Comments"; Text[250])
        {

        }
        field(14; "Mid Year Supervisor Assesment"; Text[30])
        {


            trigger OnValidate()
            begin
                // if "Mid Year Supervisor Assesment" = '' then begin
                //     "Mid Year Score" := 0;
                //     exit;
                // end;

                // Evaluate(RatingAsInteger, "Mid Year Supervisor Assesment");
                // if AppraisalRatings.Get(RatingAsInteger) then begin
                //     "Mid Year Score" := Round(Weight * (AppraisalRatings.Percentage / 100), 1, '=');
                // end;

                // Commit;
                // Rec.Modify(true);
                EmployeeAppraisalKRAs.SetLoadFields("Appraisal No", "Mid Year Score");
                EmployeeAppraisalKRAs.SetAutoCalcFields("Mid Year Score");
                EmployeeAppraisalKRAs.Reset();
                EmployeeAppraisalKRAs.SetRange("Appraisal No", Rec."Appraisal No");
                EmployeeAppraisalKRAs.SetRange(Applicable, false);
                if EmployeeAppraisalKRAs.FindSet then begin
                    repeat
                        TotalOverallRating += EmployeeAppraisalKRAs."Mid Year Score";
                    until EmployeeAppraisalKRAs.Next = 0;
                end;
                EmployeeAppraisalCompetence.SetLoadFields("Appraisal Code", "Mid Year Overall Rating");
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


                OverallRatingText := AppraisalManagement.GetAppraisalRating(CombinedRating, 100);


                HumanResourcesSetup.Get;
                //Evaluate(RatingForPassmark, HumanResourcesSetup."One Point Eligibility")
                if AppraisalHeader.Get("Appraisal No", "Employee No") then begin
                    // if AppraisalHeader."Is Long Term" then begin
                    AppraisalHeader."Mid Year Score" := CombinedRating;
                    AppraisalHeader."Mid Year Overrall rating" := OverallRatingText;
                    AppraisalHeader.Modify(true);
                    //  end;
                end;
            end;
        }
        field(15; "Mid Year Supervisor Comments"; Text[250])
        {

        }
        field(16; "End Year Supervisor Comments"; Text[250])
        {

        }
        field(17; Weight; Decimal)
        {


            trigger OnValidate()
            begin
                TotalScore := 0;
                EmployeeAppraisalKPIs.Reset();
                EmployeeAppraisalKPIs.SETRANGE("Appraisal No", Rec."Appraisal No");
                EmployeeAppraisalKPIs.SETRANGE("Employee No", Rec."Employee No");
                EmployeeAppraisalKPIs.SETRANGE("KRA Line No", Rec."KRA Line No");
                EmployeeAppraisalKPIs.SetFilter("Line No", '<>%1', Rec."Line No");
                //EmployeeAppraisalKPIs.SetRange(Applicable,false);
                IF EmployeeAppraisalKPIs.FINDSET() THEN BEGIN
                    repeat
                        EmployeeAppraisalKPIs.CALCfields(Applicable);
                        if EmployeeAppraisalKPIs.Applicable then
                            TotalScore += EmployeeAppraisalKPIs.Weight;
                    until EmployeeAppraisalKPIs.NEXT() = 0;
                END;
                TotalScore += Rec.Weight;


                EmployeeAppraisalKRAs.Reset();
                EmployeeAppraisalKRAs.SETRANGE("Appraisal No", Rec."Appraisal No");
                EmployeeAppraisalKRAs.SETRANGE("Line No", Rec."KRA Line No");
                IF EmployeeAppraisalKRAs.FindFirst() then
                    IF TotalScore > EmployeeAppraisalKRAs."Maximum Weight" THEN
                        ERROR('Total Key Performance Indicator Score %2 cannot be higher than the Key Result Area maximum  Score%1', EmployeeAppraisalKRAs."Maximum Weight", TotalScore);
            end;
        }
        field(18; "Appraisee Self Rating Ex"; Text[30])
        {


            trigger OnLookup()
            begin
                AppraisalRatings.Reset();
                if PAGE.RunModal(PAGE::"Appraisal Ratings", AppraisalRatings) = ACTION::LookupOK then
                    "Appraisee Self Rating" := AppraisalRatings.Rating;
            end;
        }
        field(19; "Appraiser Rating Ex"; Text[30])
        {


            trigger OnLookup()
            begin
                AppraisalRatings.Reset();
                if PAGE.RunModal(PAGE::"Appraisal Ratings", AppraisalRatings) = ACTION::LookupOK then
                    "Appraiser Rating" := AppraisalRatings.Rating;
            end;
        }
        field(20; "Agree Ex"; Boolean)
        {


            trigger OnLookup()
            begin
                // AppraisalRatings.Reset();
                // IF PAGE.RUNMODAL(PAGE::"Appraisal Ratings",AppraisalRatings) = ACTION::LookupOK THEN
                //  Agree:=AppraisalRatings.Rating;
            end;
        }
        field(21; "Disagreement Comments Ex"; Text[250])
        {

        }
        field(22; "Employee Comments Ex"; Text[250])
        {

        }
        field(23; "End Year Supervisor Comments E"; Text[250])
        {

        }
        field(24; "Supervisor[2] Comments"; Text[250])
        {

        }
        field(25; "KPI Score"; Decimal)
        {
            trigger OnValidate()
            begin
                Validate("Appraiser Rating", AppraisalManagement.GetAppraisalRating(Rec."KPI Score", Rec.Weight));
            end;
        }
        field(26; "Move To PIP"; Boolean)
        {

        }
        field(27; Target; Text[250])
        {

        }
        field(29; "Non Achievement Reasons"; Text[250])
        {

        }
        field(30; "Target Status"; Option)
        {

            OptionCaption = 'Achieved,Not Achieved,In Progress';
            OptionMembers = Achieved,"Not Achieved","In Progress";
        }
        field(31; "Mid Year Agreement"; Enum "Agreement Scale")
        {

        }
        field(32; "Mid Year Disagreement Comment"; Text[250])
        {

        }
        field(33; "Mid Year Score"; Decimal)
        {
            trigger OnValidate()
            begin
                Validate("Mid Year Supervisor Assesment", AppraisalManagement.GetAppraisalRating(Rec."Mid Year Score", Rec.Weight));


            end;
        }
        field(34; "Appraisee Score"; Decimal)
        {
            trigger OnValidate()
            begin
                Validate("Appraisee Self Rating", AppraisalManagement.GetAppraisalRating(Rec."Appraisee Score", Rec.Weight));
            end;
        }
        field(35; "Mid Year Appraisee Score"; Decimal)
        {
            trigger OnValidate()
            begin
                Validate("Mid Year Appraisee Assesment", AppraisalManagement.GetAppraisalRating(Rec."Mid Year Appraisee Score", Rec.Weight));
            end;
        }
        field(36; "Start Date"; Date)
        {
            trigger OnValidate()
            var
                LeaveCalendar: Record "Leave Calendar";
            begin
                if "Start Date" <> 0D then begin
                    LeaveCalendar.Reset();
                    LeaveCalendar.SetRange("Current Leave Calendar", true);
                    if LeaveCalendar.FindFirst() then begin
                        if "Start Date" < LeaveCalendar."Start Date" then
                            Error('The selected date is not within the allowed calendar dates');
                        if "Start Date" > LeaveCalendar."End Date" then
                            Error('The selected date is not within the allowed calendar dates');
                    end;
                end;
            end;
        }
        field(37; "End Date"; Date)
        {
            trigger OnValidate()
            var
                LeaveCalendar: Record "Leave Calendar";
            begin
                TestField("Start Date");
                if "End Date" < "Start Date" then
                    Error('The end date cannot preceed the start date');
                LeaveCalendar.Reset();
                LeaveCalendar.SetRange("Current Leave Calendar", true);
                if LeaveCalendar.FindFirst() then begin
                    if "End Date" < LeaveCalendar."Start Date" then
                        Error('The selected date is not within the allowed calendar dates');
                    if "End Date" > LeaveCalendar."End Date" then
                        Error('The selected date is not within the allowed calendar dates');
                end;
            end;
        }
        field(38; Applicable; Boolean)
        {
            Caption = 'Not Applicable';
            FieldClass = FlowField;
            CalcFormula = lookup("Employee Appraisal KRAs".Applicable where("Appraisal No" = field("Appraisal No"), "Line No" = field("KRA Line No")));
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
        KPI.SetRange("Appraisal No", Rec."Appraisal No");
        KPI.SetRange("Employee No", Rec."Employee No");
        KPI.SetRange("KRA Line No", Rec."KRA Line No");
        if KPI.FindLast() then
            Rec."Line No" := KPI."Line No" + 1;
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

