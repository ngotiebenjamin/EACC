table 52203713 "Training Application"
{
    DrillDownPageId = "Training Application List";
    LookupPageId = "Training Application List";

    fields
    {
        field(1; "Application No"; Code[20])
        {

        }
        field(2; "Date of Application"; Date)
        {

        }
        field(3; "Created By"; Code[70])
        {

        }
        field(4; "Created On"; Date)
        {

        }
        field(5; "No. Series"; Code[20])
        {

        }
        field(6; "Training Calender"; Code[20])
        {

            TableRelation = "Training Calender";
        }
        field(7; "Training Need"; Code[50])
        {

            TableRelation = "Training Need";
        }
        field(8; "Training Need Description"; Text[100])
        {

        }
        field(9; Division; Code[20])
        {

        }
        field(10; "Employee No"; Code[20])
        {


            trigger OnValidate()
            begin
                if Employee.Get("Employee No") then begin
                    //  Employee.TestField("Global Dimension 1 Code");
                    "Employee Name" := Employee.FullName();
                    Validate("Line Manager", Employee."Manager No.");
                    Division := Employee."Global Dimension 1 Code";
                    "Job Group" := Employee.Grade;
                    "Job Title" := Employee."Job Description";
                end;
            end;
        }
        field(11; "Employee Name"; Text[100])
        {

        }
        field(12; Status; Option)
        {

            OptionCaption = 'New,Pending Approval,Approved,Rejected,Line Manager,HRO,Closed';
            OptionMembers = New,"Pending Approval",Approved,Rejected,"Line Manager",HRO,Closed;
        }
        field(13; "Start Date"; Date)
        {

        }
        field(14; "End Date"; Date)
        {

        }
        field(15; Period; Text[50])
        {

        }
        field(16; "Expected Cost"; Decimal)
        {

        }
        field(17; Trainer; Code[20])
        {

            TableRelation = "Hr Trainers".No;
            ValidateTableRelation = false;
        }
        field(19; "Job Group"; Code[30])
        {

        }
        field(20; "Job Title"; Text[100])
        {

        }
        field(21; "Exceeds Expected Trainees"; Boolean)
        {

        }
        field(22; "Training Start Date"; Date)
        {

        }
        field(23; Department; Code[50])
        {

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


            trigger OnValidate()
            begin
                if Employee.Get("HRO No") then begin
                    "HRO Name" := Employee.FullName();
                end;
            end;
        }
        field(27; "HRO Name"; Text[70])
        {

        }
        field(28; "Line Manager"; Code[20])
        {

            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get("Line Manager") then begin
                    "Manager Name" := Employee.FullName();
                end;
            end;
        }
        field(29; "Manager Name"; Text[70])
        {

        }
        field(30; "Approval rejection Comments"; Text[250])
        {

        }
        field(31; "Nature of Training"; Text[50])
        {

        }
        field(32; "Training Type"; Text[50])
        {

        }
        field(33; "Training Category"; Text[50])
        {
            TableRelation = "Training Category";
            trigger OnValidate()
            var
            TrainingCategory: Record "Training Category";
            begin
                if TrainingCategory.Get("Training Category") then
                    "Training Category Name" := TrainingCategory."Category Description";
            end;
        }
        field(34; "Recomended Action"; Text[50])
        {

            TableRelation = "Training Recomendation";
        }
        field(35; "HRO Comments"; Text[250])
        {

        }
        field(36; "Line Manager Comments"; Text[250])
        {

        }
        field(37; "Line Manager Rejection Comment"; Text[250])
        {

        }
        field(38; "Allowed To Exceed Amount"; Boolean)
        {

        }
        field(39; Venue; Text[100])
        {

        }
        field(40; "Reason For Training"; Text[250])
        {

        }
        field(41; "Approval Entries"; Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE("Document No." = FIELD("Application No")));
            FieldClass = FlowField;
        }
        field(42; "Training Type Name"; Text[100])
        {

        }
        field(43; "Training Category Name"; Text[100])
        {

        }
        field(44; "Extra Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(45;"Training Title";Text[100])
        {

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
        TrainingCalender.Reset();
        TrainingCalender.SetRange(Closed, false);
        TrainingCalender.SetRange("Current Period", true);
        if TrainingCalender.FindFirst() then
            Validate("Training Calender", TrainingCalender."Calender Code");
        "Created By" := UserId;
        "Created On" := Today;
        "Date of Application" := Today;
    end;

    var
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        Employee: Record Employee;
        TrainingCalendar: Record "Training Calender";
        TrainingCalender: Record "Training Calender";
        UserSetup: Record "User Setup";
        TrainingPlanLines: Record "Training Plan Lines";
        PlanNo: Code[100];
        CurrentCalender: Code[50];
        TrainingApplication: Record "Training Application";
        TrainingCost: Record "Training Cost Breakdown";
        TrainingGrants: Record "Training Grants";
}

