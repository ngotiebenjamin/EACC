table 52203724 "Training Need"
{
    LookupPageId = "Training Needs";
    DrillDownPageId = "Training Needs";
    fields
    {
        field(1; "Document No"; Code[20])
        {
           
        }
        field(2; Description; Text[100])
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
            begin
                if Employee.Get("Employee No") then begin
                    "Employee Name" := Employee.FullName();
                    "Employee Specific" := true;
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
        field(12; Supervisor; Code[50])
        {
           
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
        }
        field(16; "Proposed Trainer"; Text[250])
        {
           
            TableRelation = "Hr Trainers";
            ValidateTableRelation =false;
        }
        field(17; Status; Option)
        {
           
            OptionCaption = 'New,Approved,Rejected,Applied';
            OptionMembers = New,Approved,Rejected,Applied;
        }
        field(18; "Approved Cost"; Decimal)
        {
           
        }
        field(19; Group; Code[20])
        {
           TableRelation = Dimension.Code where(Blocked=const(false));
        }
        field(20; "Target Group"; Text[100])
        {
           TableRelation = "Dimension Value".Code where("Dimension Code"=field(Group));
        }
        field(21; "No. Series"; Code[20])
        {
           
        }
        field(22; "Training Mode"; Code[30])
        {
            TableRelation = "Nature of Trainings";
        }
        field(23;"Training Calender";Code[30])
        {
            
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
        "Created By" := UserId;
        "Created On" := Today;

        TrainingCalender.Reset();
        TrainingCalender.SetRange(Closed, false);
        TrainingCalender.SetRange("Current Period", true);
        if TrainingCalender.FindFirst() then
            Validate("Training Calender", TrainingCalender."Calender Code");
    end;

    var
        Employee: Record Employee;
        HumanResourceCommentLine: Record "Human Resource Comment Line";
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        TrainingCalender: Record "Training Calender";
}

