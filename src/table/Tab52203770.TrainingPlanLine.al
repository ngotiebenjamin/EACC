table 52203770 "Training Plan Line"
{
    Caption = 'Training Plan Line';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Training Calender"; Code[20])
        {
           
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Type"; Option)
        {
            Caption = 'Type';
            OptionMembers =Individual,"Group Training";
            OptionCaption = 'Individual,Group Training';
        }
        field(4; "Need No."; Code[20])
        {
            Caption = 'Need No.';
            TableRelation =  if (Type = const(Individual))"Training Need"."Document No" else
            if (Type = const("Group Training"))  "Group Training Header"."Group Training No";
        }
        field(5; "Training Need Description"; Text[250])
        {
            Caption = 'Training Need Description';
        }
        field(6; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            TableRelation = Employee."No.";
            trigger OnValidate()
            var
                Emp: Record Employee;
            begin
                if Emp.Get(Rec."Employee No.") then begin
                    Rec."Employee Name" := Emp.FullName();
                    Rec."Global Dimension 1 Code" := Emp."Global Dimension 1 Code";
                    Rec."Global Dimension 2 Code" := Emp."Global Dimension 2 Code";
                    Rec.Supervisor := Emp."Manager No.";
                end;
            end;

        }
        field(7; "Employee Name"; Text[100])
        {
            Caption = 'Employee Name';
        }
        field(8; "Training Source"; Text[150])
        {
            Caption = 'Training Source';
            TableRelation = "Training Sources";
        }
        field(9; "Training Category"; Text[50])
        {
            Caption = 'Training Category';
            TableRelation = "Training Category";
           trigger OnValidate()
            var
                TrainingCategory: Record "Training Category";
            begin
                if TrainingCategory.Get("Training Category") then
                    "Category Name" := TrainingCategory."Category Description";
            end;
        }
        field(10; "Training Title"; Text[200])
        {
            Caption = 'Training Title';
        }
        field(11; "Training Objective"; Text[250])
        {
            Caption = 'Training Objective';
        }
        field(12; Trainer; Code[20])
        {
            Caption = 'Trainer';
            TableRelation = "Hr Trainers".No;
            ValidateTableRelation=false;
            trigger OnValidate()
            var
            HRTrainers: Record "Hr Trainers";
            begin
                if HRTrainers.Get(Rec.Trainer) then
                    "Trainer Name" := HRTrainers.Name;
            end;
        }
        field(13; "Trainer Name"; Text[100])
        {
            Caption = 'Trainer Name';
        }
        field(14; "Training Mode"; Text[50])
        {
            Caption = 'Training Mode';
            TableRelation = "Nature of Trainings";
        }
        field(15; "Category Name"; Text[100])
        {
            Caption = 'Category Name';
        }
        field(16;"Global Dimension 1 Code"; Code[20])
        {
            Caption = 'Global Dimension 1 Code';
            CaptionClass = '1,1,1';
        }
        field(17;"Global Dimension 2 Code"; Code[20])
        {
            Caption = 'Global Dimension 2 Code';
            CaptionClass = '1,2,1';
        }
        field(18;Supervisor; Code[20])
        {
            Caption = 'Supervisor';
            TableRelation = Employee."No.";
        }
        field(19;"Total Cost"; Decimal)
        {
            Caption = 'Total Cost';
           FieldClass = FlowField;
           CalcFormula = sum("Training Plan Cost".Amount where("Plan Line No."= field("Line No."),"Training Calender" = field("Training Calender")));
        }
        field(20;Venue; Text[100])
        {
            Caption = 'Venue';
        }
        field(21;"Expected Start Date"; Date)
        {
            Caption = 'Expected Start Date';
        }
        field(22;"Expected End Date"; Date)
        {
            Caption = 'Expected End Date';
        }
        field(23;Status; Option)
        {
          OptionMembers = New,"Pending Approval",Approved,Applied,Attended,"Not Attended",Cancelled;
          OptionCaption = 'New,Pending Approval,Approved,Applied,Attended,Not Attended,Cancelled';
        }
        field(24;"Application No."; Code[20])
        {
            Caption = 'Application No.';

        }
        field(25;"Training Type";Text[50])
        {
            Caption = 'Training Type';
            TableRelation = "Training Types";
        }

    }
    keys
    {
        key(PK; "Training Calender","Line No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
    TrainingPlanLine: Record "Training Plan Line";
    begin
       GetNextNo(Rec);
    end;

    procedure GetNextNo(var Rec: Record "Training Plan Line")
    var
       TrainingPlanLine: Record "Training Plan Line";
    begin
        TrainingPlanLine.Reset();
        TrainingPlanLine.SetRange("Training Calender",Rec."Training Calender");
        if TrainingPlanLine.FindLast() then
            Rec."Line No." := TrainingPlanLine."Line No." + 1
        else
            Rec."Line No." := 1;
    end;


}
