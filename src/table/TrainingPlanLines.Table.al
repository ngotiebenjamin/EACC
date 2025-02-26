table 52203726 "Training Plan Lines"
{

    fields
    {
        field(1; "Plan No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Training Need"; Code[100])
        {
            DataClassification = CustomerContent;
            TableRelation = "Training Need"."Document No";

            trigger OnValidate()
            begin
                if TrainingNeed.Get("Training Need") then begin
                    "Training Need Description" := TrainingNeed.Description;
                    "Global Dimension 1 Code" := TrainingNeed."Global Dimension 1 Code";
                end;
            end;
        }
        field(3; "Training Need Description"; Text[250])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(4; "Trainer Code"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "Hr Trainers".No;

            trigger OnValidate()
            begin
                if HrTrainers.Get("Trainer Code") then
                    "Trainer Name" := HrTrainers.Name;
            end;
        }
        field(5; "Trainer Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(6; "Expected Start Date"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Expected Start Date" = 0D then
                    exit;


                if TrainingPlan.Get("Plan No.") then
                    if "Expected Start Date" < TrainingPlan."Calender Start Date" then
                        Error('Date has be greater than %1', TrainingPlan."Calender Start Date");
            end;
        }
        field(7; "Expected End Date"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Expected End Date" = 0D then
                    exit;

                Rec.TestField("Expected Start Date");

                // IF TrainingPlan.GET("Plan No.") THEN
                //  IF "Expected End Date">TrainingPlan."Calender End Date" THEN
                //    ERROR('Date has be less than %1',TrainingPlan."Calender End Date");

                Duration := CreateDateTime("Expected End Date", 0T) - CreateDateTime("Expected Start Date", 0T);
            end;
        }
        field(8; "Estimated Cost"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(9; Duration; Duration)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(10; "Employee Specific"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(11; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(12; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(13; "Global Dimension 1 Code"; Code[50])
        {
            CaptionClass = '1,1,1';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "Dimension Value"."Dimension Code" WHERE("Global Dimension No." = FILTER(1));
        }
        field(14; "Line No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(15; "Calender Code"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Training Calender"."Calender Code";
        }
        field(16; "Expected Trainees"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(17; "No. of Applications"; Integer)
        {
            FieldClass = Normal;
        }
        field(18; "Training Venue"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(19; "Training Sponsor"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(20; "Target Group"; Text[70])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Line No.", "Plan No.", "Training Need")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if TrainingPlan.Get("Plan No.") then
            "Calender Code" := TrainingPlan."Calender Code";
    end;

    var
        TrainingPlan: Record "Training Plan";
        TrainingNeed: Record "Training Need";
        HrTrainers: Record "Hr Trainers";
}

