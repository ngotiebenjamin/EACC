table 52203539 "Group Training Header"
{
    Caption = 'Group Training';
    LookupPageId = "Group Trainings";
    DrillDownPageId = "Group Trainings";
    fields
    {
        field(1; "Group Training No"; Code[20])
        {

        }
        field(2; "Target Group"; Text[200])
        {

        }
        field(3; "Training Title"; Text[200])
        {

        }
        field(4; "Total No of Traininees"; Integer)
        {
            CalcFormula = Count("Training Group Lines" WHERE("Group Training No" = FIELD("Group Training No")));
            Editable = false;
            FieldClass = FlowField;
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
        field(10; "Proposed Trainer"; Code[50])
        {

            TableRelation = "Hr Trainers";
            ValidateTableRelation =false;
            trigger OnValidate()
            var
                Trainers: Record "Hr Trainers";
            begin
                if Trainers.Get("Proposed Trainer") then begin
                    Institution := Trainers.Name;
                    "Trainer Name" := Trainers.Name;
                end;

            end;
        }
        field(11; "Training Mode"; Text[50])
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
        field(14; "Training Need"; Text[200])
        {

            
        }
        field(16; "Expected Start Date"; Date)
        {

        }
        field(17; "Expected End Date"; Date)
        {

        }
        field(18; Institution; Text[100])
        {

        }
        field(19; Venue; Text[100])
        {

        }
        field(20; "Training Calender"; Code[20])
        {

        }
        field(26; "Training Type Name"; Text[100])
        {

        }
        field(27; "Training Category Name"; Text[100])
        {

        }
        field(28; "Trainer Name"; Text[100])
        {

        }
        field(29;"Training Objective"; Text[250])
        {

        }
        field(30;"Employee No";Code[20])
        {
            TableRelation = Employee."No.";
            trigger OnValidate()
            var
                Emp: Record Employee;
                
                begin
                    if Emp.Get("Employee No") then begin
                        "Employee Name" := Emp.FullName();
                        Supervisor:= Emp."Manager No.";
                        "Global Dimension 1 Code" := Emp."Global Dimension 1 Code";
                        "Global Dimension 2 Code" := Emp."Global Dimension 2 Code";
                    end;
                end;
        }
        field(31;"Employee Name";Text[100])
        {

        }
        field(32;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass ='1,1,1';
            TableRelation = "Dimension Value".Code where("Global Dimension No."=const(1));
        }
        field(33;"Global Dimension 2 Code";Code[20])
        {
            CaptionClass ='1,2,1';
            TableRelation = "Dimension Value".Code where("Global Dimension No."=const(2));
        }
        field(34;Supervisor;Code[20])
        {
            TableRelation = Employee."No.";
        }
        field(35;HRO;Code[20])
        {
            TableRelation = Employee."No.";
        }
          field(36; Status; Option)
        {
            OptionCaption = 'New,Pending Approval,Approved,Rejected';
            OptionMembers = New,"Pending Approval",Approved,Rejected;
        }
        field(37;"Approval Status";Option)
        {
            OptionMembers = New,Supervisor,HR,"Approved","Rejected";
            OptionCaption = 'New,Supervisor,HR,Approved,Rejected';
        }
        field(38;"Supervisor Comment";Text[250])
        {
          
        }
        field(39;"HR Comment";Text[250])
        {
           
        }
        field(40;"Training Source";Text[150])
        {
            TableRelation = "Training Sources";
        }
        field(41;Sponsorship;Enum "Training Sponsorship")
        {
           trigger OnValidate()
            var
                TrainingCostSetup: Record "Training Cost Setup";
                TrainingNeedCost: Record "Training Need Cost";
                TrainingNeedCostb: Record "Training Need Cost";
            begin
                TrainingCostSetup.Reset();
                TrainingCostSetup.SetRange(Sponsorship, Rec.Sponsorship);
                if TrainingCostSetup.FindSet() then begin
                    repeat
                        TrainingNeedCost.Reset();
                        TrainingNeedCost.SetRange("Need No.", Rec."Group Training No");
                        TrainingNeedCost.SetRange("Cost Description", TrainingCostSetup.Cost);
                        if not TrainingNeedCost.FindFirst() then begin
                            TrainingNeedCost.Init();
                            TrainingNeedCost."Need No." := Rec."Group Training No";
                            TrainingNeedCost."Cost Description" := TrainingCostSetup.Cost;
                            TrainingNeedCost.Insert(true);
                        end;

                    until TrainingCostSetup.Next() = 0;
                end;
            end;
        }
        field(42;"Estimated Cost"; Decimal)
        {
            CalcFormula = Sum("Training Need Cost".Amount WHERE("Need No." = FIELD("Group Training No")));
            Editable = false;
            FieldClass = FlowField;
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
        HumanResourcesSetup.TestField("Group Training Nos.");
        "Group Training No" := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Group Training Nos.", Today, true);
        HRO := HumanResourcesSetup."Training HRO";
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

