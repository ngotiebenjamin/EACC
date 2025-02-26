table 52203547 "HR Jobs"
{
    DrillDownPageID = "Approved Hr Jobs";
    LookupPageID = "Approved Hr Jobs";

    fields
    {
        field(1; "Job ID"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Pending Approval,Approved,Rejected';
            OptionMembers = New,"Pending Approval",Approved,Rejected;
        }
        field(3; "Position Reporting to"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "HR Jobs"."Job ID";

            trigger OnValidate()
            begin
                if HRJobs.Get("Position Reporting to") then
                    "Reporting to Description" := HRJobs."Job Description";
            end;
        }
        field(4; "Occupied Positions"; Integer)
        {
            CalcFormula = Count(Employee WHERE("Job Title" = FIELD("Job ID"),
                                                Status = FILTER(Active)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; "Job Description"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1), Blocked = const(false));

            trigger OnValidate()
            begin
                "Global Dimension 1 Name" := '';
                DimensionValue.Reset();
                DimensionValue.SetRange(DimensionValue.Code, "Global Dimension 1 Code");
                if DimensionValue.Find('-') then begin
                    "Global Dimension 1 Name" := DimensionValue.Name;
                end;
            end;
        }
        field(8; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2), "Dimension 1 Link Code" = field("Global Dimension 1 Code"), Blocked = const(false));

            trigger OnValidate()
            begin
                "Global Dimension 2 Name" := '';
                DimensionValue.Reset();
                DimensionValue.SetRange(DimensionValue.Code, "Global Dimension 2 Code");
                if DimensionValue.Find('-') then begin
                    "Global Dimension 2 Name" := DimensionValue.Name;
                end;
            end;
        }
        field(10; "Created By"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(11; "Supervisor/Manager"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No." where("Employee Status" = const(Active));

            trigger OnValidate()
            begin

                if Employee.Get("Supervisor/Manager") then
                    "Supervisor Name" := Employee."Full Name";
            end;
        }
        field(12; "Supervisor Name"; Text[60])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(14; "Date Created"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(15; "Is Supervisor"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(16; "Global Dimension 1 Name"; Text[100])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,1,1';
            Editable = false;
        }
        field(17; "Global Dimension 2 Name"; Text[100])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,1,2';
            Editable = false;
        }
        field(18; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(19; "No. of Positions"; Integer)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "No. of Positions" = 0 then
                    exit;
                CalcFields("Occupied Positions");
                "Vacant Positions" := "No. of Positions" - "Occupied Positions";
            end;
        }
        field(20; "Vacant Positions"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(21; "Notice Period"; DateFormula)
        {
            DataClassification = CustomerContent;
            Description = '+';
        }
        field(22; "Pass Mark"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(23; Grade; Code[5])
        {
            DataClassification = CustomerContent;
            TableRelation = "Employee Payroll Scales".Scale;
            trigger OnValidate()
            Var
            JobManagement: Codeunit "Job Application Management";
            begin
                JobManagement.GetJobCompetencies(Rec);
            end;
        }
        field(24; Pointer; Code[5])
        {
            DataClassification = CustomerContent;
            TableRelation = "Salary Scale Pointers".Pointer WHERE(Scale = FIELD(Grade));
        }
        field(25; "Reporting to Description"; Code[100])
        {
            DataClassification = CustomerContent;
        }
        field(26; "Job Purpose"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(27; "Professional Body Member"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Professional Bodies".Code;
        }
        field(28; Sequence; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(29; "Key Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(30; "Job Level"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Entry level, Management level, Officer level';
            OptionMembers = " ","Entry level"," Management level"," Officer level";
        }
        field(31; "Critically Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,High,Medium,Low';
            OptionMembers = " ",High,Medium,Low;
        }
        field(32; "Marked For succession"; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Job ID")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Job ID", "Job Description")
        {
        }
    }

    trigger OnInsert()
    begin

        if HumanResourcesSetup.Get then begin
            HumanResourcesSetup.TestField("Job Nos");
            "Job ID" := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Job Nos", Today, true);
        end;

        "Created By" := UserId;
        "Date Created" := Today;
    end;

    var
        DimensionValue: Record "Dimension Value";
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        Employee: Record Employee;
        HRJobs: Record "HR Jobs";
}

