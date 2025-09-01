table 52203425 "Academic Training"
{

    fields
    {
        field(1; "Group Training No"; Code[20])
        {
            trigger OnValidate()
            begin

            end;
        }
        field(2; "Target Group"; Text[100])
        {
           
        }
        field(3; "Training Title"; Text[100])
        {
           
        }
        field(4; "Total No of Traininees"; Integer)
        {
           
        }
        field(5; "Created By"; Code[70])
        {
           
        }
        field(6; "Created On"; DateTime)
        {
           
        }
        field(7; "Uploaded on"; DateTime)
        {
           
        }
        field(8; "Uploaded By"; Code[70])
        {
           
        }
        field(9; "No. Series"; Code[20])
        {
           
        }
        field(10; Trainer; Text[50])
        {
           
            TableRelation = "Hr Trainers";
            ValidateTableRelation =false;
            trigger OnValidate()
            var
                Trainers: Record "Hr Trainers";
            begin
                if Trainers.Get(Trainer) then
                    Institution := Trainers.Name;
            end;
        }
        field(11; "Nature of training"; Text[50])
        {
           
            TableRelation = "Nature of Trainings";
        }
        field(12; "Training Type"; Text[50])
        {
           
            TableRelation = "Training Types";

            trigger OnValidate()
            begin
                if TrainingTypes.Get("Training Type") then
                    "Training Type Name" := TrainingTypes."Type Description";
            end;
        }
        field(13; "Training Category"; Text[50])
        {
           
            TableRelation = "Training Category";

            trigger OnValidate()
            begin
                if TrainingCategory.Get("Training Category") then
                    "Training Category Name" := TrainingCategory."Category Description";
            end;
        }
        field(14; "Training Need"; Code[20])
        {
           
            TableRelation = "Training Need"."Document No";
            ValidateTableRelation =false;

            trigger OnValidate()
            begin
                if TrainingNeed.Get("Training Need") then
                    "Training Need Description" := TrainingNeed.Description;
            end;
        }
        field(15; "Training Need Description"; Text[200])
        {
           
        }
        field(16; "Expected Start Date"; Date)
        {
           
        }
        field(17; "Expected End Date"; Date)
        {
           trigger OnValidate()
           begin
            if Rec."Expected Start Date" > Rec."Expected End Date" then
                Error('Expected Start Date cannot be earlier than Expected Start Date');
           end;
        }
        field(18; Institution; Text[100])
        {
           
            //TableRelation = "Program Training Header"
        }
        field(19; Venue; Text[100])
        {
           
        }
        field(20; "Training Calender"; Code[50])
        {
           
            TableRelation = "Training Calender"."Calender Code";
        }
        field(21; Status; Option)
        {
           
            OptionCaption = 'New,Applied';
            OptionMembers = New,Applied;
        }
        field(22; "Employee No"; Code[20])
        {
           
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get("Employee No") then
                    "Employee Name" := Employee.FullName();
            end;
        }
        field(23; "Employee Name"; Text[70])
        {
           
        }
        field(24; "Approved Cost"; Decimal)
        {
            CalcFormula = Sum("Cost Staging Breakdown".Amount WHERE("Application No" = FIELD("Group Training No")));
            FieldClass = FlowField;
        }
        field(25; "Reasons For Training"; Text[250])
        {
           
        }
        field(26; "Training Type Name"; Text[100])
        {
           
        }
        field(27; "Training Category Name"; Text[100])
        {
           
        }
        field(28;"Training Need Category";Code[30])
        {
           
            TableRelation = "Training Need Category";
            trigger OnValidate()
            var
                TrainingNeedCategory: Record "Training Need Category";
            begin
                if TrainingNeedCategory.Get("Training Need Category") then
                    "Need Category Description" := TrainingNeedCategory.Description;
            end;
        }
        field(29; "Need Category Description"; Text[100])
        {
           
            Caption = 'Training Need Category Name';
        }
        field(30; Department; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Department Name" WHERE("No." = FIELD("Employee No")));
        }
        field(31; "Training Source"; Text[150])
        {
            TableRelation = "Training Sources";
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
        HumanResourcesSetup.TestField("Academic Training Nos.");
        if "Group Training No" = '' then
        "Group Training No" := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Academic Training Nos.", Today, true);
        "Created By" := UserId;
        "Created On" := CurrentDateTime;

        TrainingCalender.Reset();
        TrainingCalender.SetRange(Closed, false);
        TrainingCalender.SetRange("Current Period", true);
        if TrainingCalender.FindFirst() then
            Validate("Training Calender", TrainingCalender."Calender Code");
        // else
    end;

    var
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        TrainingNeed: Record "Training Need";
        Employee: Record Employee;
        TrainingTypes: Record "Training Types";
        TrainingCategory: Record "Training Category";
        TrainingCalender: Record "Training Calender";
}

