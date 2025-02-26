table 52203539 "Group Training Header"
{

    fields
    {
        field(1; "Group No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Target Group"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Training Title"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Total No of Traininees"; Integer)
        {
            CalcFormula = Count("Training Group Lines" WHERE("Group No" = FIELD("Group No")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Created On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Uploaded on"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(8; "Uploaded By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(9; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(10; Trainer; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Hr Trainers";
            ValidateTableRelation =false;
        }
        field(11; "Nature of training"; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Nature of Trainings";
        }
        field(12; "Training Type"; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Training Types";

            trigger OnValidate()
            begin
                if TrainingTypes.Get("Training Type") then
                    "Training Type Name" := TrainingTypes."Type Description";
            end;
        }
        field(13; "Training Category"; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Training Category";

            trigger OnValidate()
            begin
                if TrainingCategory.Get("Training Category") then
                    "Training Category Name" := TrainingCategory."Category Description";
            end;
        }
        field(14; "Training Need"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "Training Need";

            trigger OnValidate()
            begin
                if TrainingNeed.Get("Training Need") then
                    "Training Need Description" := TrainingNeed.Description;
            end;
        }
        field(15; "Training Need Description"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(16; "Expected Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(17; "Expected End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(18; Institution; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(19; Venue; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(20; "Training Calender"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(26; "Training Type Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(27; "Training Category Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Group No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField("Group Training Nos.");
        "Group No" := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Group Training Nos.", Today, true);

        "Created By" := UserId;
        "Created On" := CurrentDateTime;

        TrainingCalender.Reset();
        TrainingCalender.SetRange("Current Period", true);
        TrainingCalender.findfirst();

        "Training Calender" := TrainingCalender."Calender Code";
    end;

    var
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        TrainingNeed: Record "Training Need";
        TrainingCalender: Record "Training Calender";
        TrainingTypes: Record "Training Types";
        TrainingCategory: Record "Training Category";
}

