table 52203724 "Training Need"
{
    LookupPageId = "Training Needs";
    DrillDownPageId = "Training Needs";
    fields
    {
        field(1; "Document No"; Code[20])
        {
           
        }
        field(2; Description; Text[200])
        {
           
        }
        field(3; "Global Dimension 1 Code"; Code[50])
        {
            CaptionClass = '1,1,1';
           
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(4; "Created By"; Code[70])
        {
           
        }
        field(5; "Created On"; Date)
        {
           
        }
        field(6; "Employee Specific"; Boolean)
        {
           
        }
        field(7; "Employee No"; Code[30])
        {
           
            TableRelation = Employee."No.";

            trigger OnValidate()
            var
            UserSetup: Record "User Setup";
            begin
                if Employee.Get("Employee No") then begin
                    Rec."Employee Name" := Employee.FullName();
                    Rec."Global Dimension 1 Code" := Employee."Global Dimension 1 Code";
                    Rec."Global Dimension 2 Code" := Employee."Global Dimension 2 Code";
                    Rec.Supervisor := Employee."Manager No.";
                    "Employee Specific" := true;
                    UserSetup.Reset();
                    UserSetup.SetRange("Employee No.", "Employee No");
                    if UserSetup.findfirst() then
                    Rec."Created By" := UserSetup."User ID";
                end;
            end;
        }
        field(8; "Employee Name"; Text[70])
        {
           
            Editable = false;
        }
        field(9; "From Appraisal"; Boolean)
        {
           
            Editable = false;
        }
        field(10; "Appraisal Calender"; Code[50])
        {
           
            Editable = false;
            TableRelation = "Appraisal Calender";
        }
        field(11; "Appraisal Period"; Text[100])
        {
           
            Editable = false;
        }
        field(12; Supervisor; Code[20])
        {
           TableRelation = Employee."No.";
        }
        field(13; "Training Source"; Text[150])
        {
           
            TableRelation = "Training Sources";
        }
        field(14; "Training Objective"; Text[250])
        {
           
        }
        field(15; "Training Category"; Text[50])
        {
           TableRelation = "Training Category";
           trigger OnValidate()
            var
                TrainingCategory: Record "Training Category";
            begin
                if TrainingCategory.Get("Training Category") then
                    "Category Name" := TrainingCategory."Category Description";
            end;
        }
        field(16; "Proposed Trainer"; Code[20])
        {
           
            TableRelation = "Hr Trainers";
            ValidateTableRelation =false;
            trigger OnValidate()
            var
            HRTrainers: Record "Hr Trainers";
            begin
                if HRTrainers.Get("Proposed Trainer") then
                    "Trainer Name" := HRTrainers.Name;
            end;
        }
        field(17; Status; Option)
        {
           
            OptionCaption = 'New,Pending Approval,Approved,Rejected';
            OptionMembers = New,"Pending Approval",Approved,Rejected;
        }
        field(18; "Total Cost"; Decimal)
        {
           FieldClass = FlowField;
            CalcFormula = Sum("Training Need Cost".Amount WHERE("Need No." = field("Document No")));
            Editable = false;
        }
        field(21; "No. Series"; Code[20])
        {
           
        }
        field(22; "Training Mode"; Text[50])
        {
            TableRelation = "Nature of Trainings";
        }
        field(23;"Training Calender";Code[50])
        {
            TableRelation = "Training Calender"."Calender Code";
        }
        field(24;"Global Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,1,2';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2)
                ,Blocked=const(false),"Dimension 1 Link Code"=field("Global Dimension 1 Code"));
        }
        field(25;"Trainer Name";Text[100])
        {
            Editable = false;
        }
        field(26;"Category Name";Text[100])
        {
            Editable = false;
        }
        field(27;"Training Title";Text[200])
        {

        }
        field(28;"Approval Status";Option)
        {
            OptionMembers =New,Supervisor,HR,"Approved","Rejected";
            OptionCaption = 'New,Supervisor,HR,Approved,Rejected';
        }
        field(29;HRO;Code[20])
        {
            TableRelation = Employee."No.";
        }
        field(30;"Supervisor Comment";Text[250])
        {
          
        }
        field(31;"HR Comment";Text[250])
        {
           
        }
        field(32;"Sent To Plan";Boolean)
        {
            Editable = false;
        }
        field(33;"Plan Line No.";Integer)
        {
            Editable = false;
        }
        field(34;Venue;Text[100])
        {
           
        }
        field(35;"Expected Start Date";Date)
        {
           
        }
        field(36;"Expected End Date";Date)
        {
           
        }
        field(37; Sponsorship; Enum "Training Sponsorship")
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
                        TrainingNeedCost.SetRange("Need No.", Rec."Document No");
                        TrainingNeedCost.SetRange("Cost Description", TrainingCostSetup.Cost);
                        if not TrainingNeedCost.FindFirst() then begin
                            TrainingNeedCost.Init();
                            TrainingNeedCost."Need No." := Rec."Document No";
                            TrainingNeedCost."Cost Description" := TrainingCostSetup.Cost;
                            TrainingNeedCost.Insert(true);
                        end;

                    until TrainingCostSetup.Next() = 0;
                end;
            end;
        }
 
    }

    keys
    {
        key(Key1; "Document No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField("Training Need Nos");
        "Document No" := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Training Need Nos", Today, true);
        Rec.HRO := HumanResourcesSetup."Training HRO";
        "Created By" := UserId;
        "Created On" := Today;

        TrainingCalender.Reset();
        TrainingCalender.SetRange(Closed, false);
        TrainingCalender.SetRange("Current Period", true);
        if TrainingCalender.FindFirst() then
            Rec.Validate("Training Calender", TrainingCalender."Calender Code");
    end;

    var
        Employee: Record Employee;
        HumanResourceCommentLine: Record "Human Resource Comment Line";
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        TrainingCalender: Record "Training Calender";
}

