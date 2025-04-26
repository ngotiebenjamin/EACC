table 52203547 "HR Jobs"
{
    DrillDownPageID = "Approved Hr Jobs";
    LookupPageID = "Approved Hr Jobs";

    fields
    {
        field(1; "Job ID"; Code[20])
        {

        }
        field(2; Status; Option)
        {

            OptionCaption = 'New,Pending Approval,Approved,Rejected';
            OptionMembers = New,"Pending Approval",Approved,Rejected;
        }
        field(3; "Position Reporting to"; Code[20])
        {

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

        }
        field(6; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';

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
            Editable = false;
        }
        field(11; "Supervisor/Manager"; Code[50])
        {

            TableRelation = Employee."No." where("Employee Status" = const(Active));

            trigger OnValidate()
            begin

                if Employee.Get("Supervisor/Manager") then
                    "Supervisor Name" := Employee.FullName();
            end;
        }
        field(12; "Supervisor Name"; Text[60])
        {

            Editable = false;
        }
        field(14; "Date Created"; Date)
        {

        }
        field(15; "Is Supervisor"; Boolean)
        {

        }
        field(16; "Global Dimension 1 Name"; Text[100])
        {

            CaptionClass = '1,1,1';
            Editable = false;
        }
        field(17; "Global Dimension 2 Name"; Text[100])
        {

            CaptionClass = '1,1,2';
            Editable = false;
        }
        field(18; "No. Series"; Code[20])
        {

        }
        field(19; Establishment; Integer)
        {


            trigger OnValidate()
            begin
                if Establishment = 0 then
                    exit;
                CalcFields("Occupied Positions");
                "Vacant Positions" := Establishment - "Occupied Positions";
            end;
        }
        field(20; "Vacant Positions"; Integer)
        {

        }
        field(21; "Notice Period"; DateFormula)
        {

            Description = '+';
        }
        field(22; "Pass Mark"; Decimal)
        {

        }
        field(23; Grade; Code[5])
        {

            TableRelation = "Employee Payroll Scales".Scale;
            trigger OnValidate()
            Var
            JobManagement: Codeunit "Job Application Management";
            begin
                JobManagement.GetJobCompetencies(Rec);
            end;
        }
        field(24; Pointer; Code[20])
        {

            TableRelation = "Salary Scale Pointers".Step WHERE(Scale = FIELD(Grade));
        }
        field(25; "Reporting to Description"; Code[100])
        {

        }
        field(26; "Job Purpose"; Text[250])
        {

        }
        field(27; "Professional Body Member"; Code[50])
        {

            TableRelation = "Professional Bodies".Code;
        }
        field(28; Sequence; Integer)
        {

        }
        field(29; "Key Comments"; Text[250])
        {

        }
        field(30; "Job Level"; Option)
        {

            OptionCaption = ' ,Entry level, Management level, Officer level';
            OptionMembers = " ","Entry level"," Management level"," Officer level";
        }
        field(31; "Critically Status"; Option)
        {

            OptionCaption = ' ,High,Medium,Low';
            OptionMembers = " ",High,Medium,Low;
        }
        field(32; "Marked For succession"; Boolean)
        {

        }
        field(33; Level; Code[20])
        {
            TableRelation = Dimension.Code WHERE(Blocked = CONST(false));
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

