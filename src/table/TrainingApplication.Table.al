table 52203713 "Training Application"
{
    DrillDownPageId = "Training Application List";
    LookupPageId = "Training Application List";

    fields
    {
        field(1; "Application No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Date of Application"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(3; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Created On"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(5; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Training Calender"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "Training Calender";
        }
        field(7; "Training Need"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Training Need";
        }
        field(8; "Training Need Description"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(9; Division; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(10; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if Employee.Get("Employee No") then begin
                    Employee.TestField("Global Dimension 1 Code");
                    "Employee Name" := Employee."Full Name";
                    Validate("Line Manager", Employee."Manager No.");
                    Division := Employee."Global Dimension 1 Code";
                    "Job Group" := Employee.Grade;
                    "Job Title" := Employee."Job Description";
                end;
            end;
        }
        field(11; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(12; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Pending Approval,Approved,Rejected,Line Manager,HRO,Closed';
            OptionMembers = New,"Pending Approval",Approved,Rejected,"Line Manager",HRO,Closed;
        }
        field(13; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(14; "End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(15; Period; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(16; "Expected Cost"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(17; Trainer; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "Hr Trainers".No;
            ValidateTableRelation = false;
        }
        field(19; "Job Group"; Code[30])
        {
            DataClassification = CustomerContent;
        }
        field(20; "Job Title"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(21; "Exceeds Expected Trainees"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(22; "Training Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(23; Department; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(24; "CPD Approved Cost"; Decimal)
        {
            CalcFormula = Sum("Training Cost Breakdown".Amount WHERE("Application No" = FIELD("Application No"),
                                                                      Editable = CONST(false)));
            FieldClass = FlowField;
        }
        field(25; "Total Cost"; Decimal)
        {
            CalcFormula = Sum("Training Cost Breakdown".Amount WHERE("Application No" = FIELD("Application No"),
                                                                      Editable = CONST(true)));
            FieldClass = FlowField;
        }
        field(26; "HRO No"; Code[20])
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if Employee.Get("HRO No") then begin
                    "HRO Name" := Employee."Full Name";
                end;
            end;
        }
        field(27; "HRO Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(28; "Line Manager"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get("Line Manager") then begin
                    "Manager Name" := Employee."Full Name";
                end;
            end;
        }
        field(29; "Manager Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(30; "Approval rejection Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(31; "Nature of Training"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(32; "Training Type"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(33; "Training Category"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(34; "Recomended Action"; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Training Recomendation";
        }
        field(35; "HRO Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(36; "Line Manager Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(37; "Line Manager Rejection Comment"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(38; "Allowed To Exceed Amount"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(39; Venue; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(40; "Reason For Training"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(41; "Approval Entries"; Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE("Document No." = FIELD("Application No")));
            FieldClass = FlowField;
        }
        field(42; "Training Type Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(43; "Training Category Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(44; "Extra Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(45;"Training Title";Text[100])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Application No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        TrainingCost.Reset();
        TrainingCost.SetRange("Application No", Rec."Application No");
        if TrainingCost.FindSet then
            TrainingCost.DeleteAll;

        TrainingGrants.Reset();
        TrainingGrants.SetRange("Application No", Rec."Application No");
        if TrainingGrants.FindSet then
            TrainingGrants.DeleteAll;
    end;

    trigger OnInsert()
    begin

        if "Application No" = '' then begin
            HumanResourcesSetup.Get;
            HumanResourcesSetup.TestField("Training Application Nos");
            "Application No" := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Training Application Nos", Today, true);
        end;

        if UserSetup.Get(UserId) then begin
            UserSetup.TestField("Employee No.");
            "Employee No" := UserSetup."Employee No.";
            Validate("Employee No");
        end;

        "Created By" := UserId;
        "Created On" := Today;
        "Date of Application" := Today;
    end;

    var
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        Employee: Record Employee;
        TrainingCalendar: Record "Training Calender";
        UserSetup: Record "User Setup";
        TrainingPlanLines: Record "Training Plan Lines";
        PlanNo: Code[100];
        CurrentCalender: Code[50];
        TrainingApplication: Record "Training Application";
        TrainingCost: Record "Training Cost Breakdown";
        TrainingGrants: Record "Training Grants";
}

