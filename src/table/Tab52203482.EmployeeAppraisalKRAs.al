table 52203482 "Employee Appraisal KRAs"
{

    fields
    {
        field(1; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "Appraisal No"; Code[20])
        {
        }
        field(3; "Employee No"; Code[10])
        {
        }
        field(4; KRA; Text[250])
        {
        }
        field(5; "Perfomance Level"; Text[30])
        {

            trigger OnLookup()
            begin
                /*AppraisalPerfomance.Reset();
                IF PAGE.RUNMODAL(PAGE::"Perfomance Level",AppraisalPerfomance) = ACTION::LookupOK THEN
                  "Perfomance Level":=AppraisalPerfomance."Perfomace Level";*/

            end;
        }
        field(6; "Perfomance Comment"; Text[30])
        {
        }
        field(7; "Appraisee Self Rating"; Text[30])
        {

            trigger OnLookup()
            begin
                AppraisalRatings.Reset();
                if PAGE.RunModal(PAGE::"Appraisal Ratings", AppraisalRatings) = ACTION::LookupOK then
                    "Appraisee Self Rating" := AppraisalRatings.Rating;
            end;
        }
        field(8; "Appraiser Rating"; Text[30])
        {

            trigger OnLookup()
            begin
                AppraisalRatings.Reset();
                if PAGE.RunModal(PAGE::"Appraisal Ratings", AppraisalRatings) = ACTION::LookupOK then
                    "Appraiser Rating" := AppraisalRatings.Rating;
            end;
        }
        field(9; "Agreed Rating"; Decimal)
        {
            CalcFormula = Sum("Employee Appraisal KPIs"."KPI Score" WHERE("Appraisal No" = FIELD("Appraisal No"),
                                                                           "Employee No" = FIELD("Employee No"),
                                                                           "KRA Line No" = FIELD("Line No")));
            FieldClass = FlowField;
        }
        field(10; "Rating Comments"; Text[250])
        {
        }
        field(11; "Employee Comments"; Text[250])
        {
        }
        field(12; "New Emp. Supervisor Comment"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(13; "New Emp. Self Rating"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(14; "New Emp. Supervisor Rating"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(15; "New Emp. Hr Rating"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(16; "New Emp. Comments"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(17; "New Emp. Hr Comments"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(18; "Move To PIP"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(19; "Total Weigth"; Decimal)
        {
            CalcFormula = Sum("Employee Appraisal KPIs".Weight WHERE("KRA Line No" = FIELD("Line No"),
                                                                      "Appraisal No" = FIELD("Appraisal No")));
            FieldClass = FlowField;
        }
        field(20; "Maximum Weight"; Decimal)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if AppraisalHeader.Get("Appraisal No", "Employee No") then begin
                    HumanResourcesSetup.Get;
                    EmployeeAppraisalKRAs.Reset();
                    EmployeeAppraisalKRAs.SetRange("Appraisal No", Rec."Appraisal No");
                    EmployeeAppraisalKRAs.SetRange("Employee No", Rec."Employee No");
                    EmployeeAppraisalKRAs.SetFilter("Line No", '<>%1', Rec."Line No");
                    EmployeeAppraisalKRAs.SetRange(Applicable, true);
                    if EmployeeAppraisalKRAs.FindSet then begin
                        EmployeeAppraisalKRAs.CalcSums("Maximum Weight");
                        if (EmployeeAppraisalKRAs."Maximum Weight" + Rec."Maximum Weight") > HumanResourcesSetup."KRA Percentage" then
                            Error('You cannot exceed %1', HumanResourcesSetup."KRA Percentage");
                    end;
                end;
            end;
        }
        field(21; "Mid Year Score"; Decimal)
        {
            CalcFormula = Sum("Employee Appraisal KPIs"."Mid Year Score" WHERE("Appraisal No" = FIELD("Appraisal No"),
                                                                                "Employee No" = FIELD("Employee No"),
                                                                                "KRA Line No" = FIELD("Line No")));
            FieldClass = FlowField;
        }
        field(22; "Mid Year Overall Rating"; Decimal)
        {
            CalcFormula = Sum("Employee Appraisal KPIs"."Mid Year Score" WHERE("KRA Line No" = FIELD("Line No"),
                                                                                "Appraisal No" = FIELD("Appraisal No")));
            FieldClass = FlowField;
        }
        field(23; Applicable; Boolean)
        {
            InitValue = false;
        }
        field(24; "Goal Setting Status"; Option)
        {
            Editable = false;
            OptionCaption = 'New,Supervisor Level,Supervisor Two,Closed,Nullified';
            OptionMembers = New,"Supervisor Level","Supervisor Two",Closed,Nullified;
            FieldClass = FlowField;
            CalcFormula = lookup("Appraisal Header"."Goal Setting Status" where("Appraisal No" = field("Appraisal No"), "Employee No" = field("Employee No")));
        }
        field(25; "Activity Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(26; "Key Activity Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(27; "Strategy Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(28; "Objective Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Line No", "Appraisal No", "Employee No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        EmployeeAppraisalKPIs.Reset();
        EmployeeAppraisalKPIs.SetRange("Appraisal No", Rec."Appraisal No");
        EmployeeAppraisalKPIs.SetRange("Employee No", Rec."Employee No");
        EmployeeAppraisalKPIs.SetRange("KRA Line No", Rec."Line No");
        if EmployeeAppraisalKPIs.FindSet then
            EmployeeAppraisalKPIs.DeleteAll;
    end;

    trigger OnInsert()
    begin
        Applicable := true;
        EmployeeAppraisalKRAs.Reset();
        EmployeeAppraisalKRAs.SetRange("Appraisal No", Rec."Appraisal No");
        EmployeeAppraisalKRAs.SetRange("Employee No", Rec."Employee No");
        EmployeeAppraisalKRAs.SetAscending("Line No", true);
        EmployeeAppraisalKRAs.SetCurrentKey("Line No");
        EmployeeAppraisalKRAs.SetFilter("Line No", '>%1', Rec."Line No");
        if EmployeeAppraisalKRAs.FindSet then begin
            repeat
            // EmployeeAppraisalKRAs.TestField("Maximum Weight");
            //  EmployeeAppraisalKRAs.CalcFields("Total Weigth");
            // if EmployeeAppraisalKRAs."Total Weigth" <> EmployeeAppraisalKRAs."Maximum Weight" then
            //     Error('You cannot create a new KRA until you complete the previous one');
            until EmployeeAppraisalKRAs.Next = 0;
        end;
    end;

    var
        AppraisalRatings: Record "Appraisal Ratings";
        AppraisalPerfomance: Record "Appraisal Perfomance";
        EmployeeAppraisalKRAs: Record "Employee Appraisal KRAs";
        HumanResourcesSetup: Record "Human Resources Setup";
        AppraisalHeader: Record "Appraisal Header";
        EmployeeAppraisalKPIs: Record "Employee Appraisal KPIs";
}

