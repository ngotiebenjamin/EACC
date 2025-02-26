table 52203587 "Job Succession Header"
{
    DrillDownPageID = "Succession List";
    LookupPageID = "Succession List";

    fields
    {
        field(1; "Succession No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Succession Calender"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Created On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(5; "Job Code"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "HR Jobs"."Job ID" WHERE("Marked For succession" = CONST(true));

            trigger OnValidate()
            begin
                if HRJobs.Get("Job Code") then begin
                    "Job Title" := HRJobs."Job Description";
                    "Job Level" := HRJobs."Job Level";
                    "Job Purpose" := HRJobs."Job Purpose";
                    "Job Title" := HRJobs."Job Description";
                    Grade := HRJobs.Grade;
                    JobSuccessionCompetencies.Reset();
                    JobSuccessionCompetencies.SetRange("Succession No", Rec."Succession No");
                    if JobSuccessionCompetencies.FindSet then
                        JobSuccessionCompetencies.DeleteAll;

                    /*HrJobCompetencies.Reset();
                    HrJobCompetencies.SETRANGE("Job ID","Job Code");
                    IF HrJobCompetencies.FINDSET THEN
                      BEGIN
                        REPEAT
                          JobSuccessionCompetencies.INIT;
                          JobSuccessionCompetencies."Succession No":="Succession No";
                          JobSuccessionCompetencies."Competence Description":=HrJobCompetencies."Competence Description";
                          JobSuccessionCompetencies."Job ID":=HrJobCompetencies."Job ID";
                          JobSuccessionCompetencies.INSERT;
                        UNTIL HrJobCompetencies.NEXT=0;
                      END;*/
                end;

            end;
        }
        field(6; "Job Title"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(7; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Job Purpose"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(9; Grade; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "Employee Payroll Scales";
        }
        field(10; "Criticality Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,High,Medium,Low';
            OptionMembers = " ",High,Medium,Low;
        }
        field(11; "Job Level"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Entry level, Management level, Officer level';
            OptionMembers = " ","Entry level"," Management level"," Officer level";
        }
    }

    keys
    {
        key(Key1; "Succession No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if HumanResourcesSetup.Get then begin
            HumanResourcesSetup.TestField("Succession Nos.");
            "Succession No" := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Succession Nos.", Today, true);
        end;

        SuccessionCalender.Reset();
        SuccessionCalender.SetRange("Current Period", true);
        SuccessionCalender.findfirst();

        "Succession Calender" := SuccessionCalender."Calender Code";

        "Created By" := UserId;
        "Created On" := CreateDateTime(Today, Time);
    end;

    var
        HRJobs: Record "HR Jobs";
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        HrJobCompetencies: Record "Hr Job Competencies";
        JobSuccessionCompetencies: Record "Job Succession Competencies";
        SuccessionCalender: Record "Succession Calender";
}

