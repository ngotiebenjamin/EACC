table 52203673 "Program Training Header"
{

    fields
    {
        field(1; "Group Training No"; Code[20])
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
            CalcFormula = Count("Program Training Lines" WHERE("Group Training No" = FIELD("Group Training No")));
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
        field(21; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Applied';
            OptionMembers = New,Applied;
        }
        field(22; Requester; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get(Requester) then
                    "Requester Name" := Employee.FullName();
            end;
        }
        field(23; "Requester Name"; Text[100])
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
        key(Key1; "Group Training No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField("Program wide Training Nos.");
        "Group Training No" := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Program wide Training Nos.", Today, true);

        "Created By" := UserId;
        "Created On" := CurrentDateTime;
    end;

    var
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        TrainingNeed: Record "Training Need";
        Employee: Record Employee;
        TrainingTypes: Record "Training Types";
        TrainingCategory: Record "Training Category";
}

