table 52203438 "Appraisal Setup"
{

    fields
    {
        field(1; "Appraisal Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(2; "Appraisal Description"; Text[150])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(4; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(5; Status; Option)
        {
            DataClassification = CustomerContent;
            Editable = false;
            OptionCaption = 'New,Running,Terminated';
            OptionMembers = New,Running,Terminated;
        }
        field(6; "Running Period"; DateFormula)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                "End Date" := CalcDate("Running Period", "Start Date");
            end;
        }
        field(7; "KRAs Weight"; Decimal)
        {
            CalcFormula = Sum("Apprisal KRAs"."Weight %" WHERE("Appraisal Code" = FIELD("Appraisal Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Max KRA Weight"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(9; "Total Appraisals"; Integer)
        {
            CalcFormula = Count("Appraisal Header" WHERE("Appraisal No" = FIELD("Appraisal Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Approved Appraisals"; Integer)
        {
            CalcFormula = Count("Appraisal Header" WHERE("Appraisal No" = FIELD("Appraisal Code"),
                                                          "Employee User Id" = CONST('2')));
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Department Code"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "Responsibility Center";
        }
        field(12; "Created By"; Code[100])
        {
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "User Setup";
        }
        field(13; "Created On"; Date)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(14; "Last Updated By"; Code[100])
        {
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "User Setup";
        }
        field(15; "Last Updated On"; Date)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Appraisal Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        GeneralSetup.Get();
        GeneralSetup.TestField("Appraisal Nos");
        if "Appraisal Code" = '' then
            "Appraisal Code" := NoSeriesManagement.GetNextNo(GeneralSetup."Appraisal Nos", Today, true);
        "Created By" := UserId;
        "Created On" := Today;
        "Last Updated By" := UserId;
        "Last Updated On" := Today;
    end;

    trigger OnModify()
    begin
        "Last Updated By" := UserId;
        "Last Updated On" := Today;
    end;

    var
        GeneralSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
}

