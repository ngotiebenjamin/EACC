table 52203584 "Job Requisition"
{
    DrillDownPageID = "Advertised Hr Job Requisition";
    LookupPageID = "Advertised Hr Job Requisition";

    fields
    {
        field(1; "Requisition No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Job Id"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "HR Jobs"."Job ID" WHERE(Status = CONST(Approved));

            trigger OnValidate()
            begin
                if HRJobs.Get("Job Id") then begin
                    "Job Description" := HRJobs."Job Description";
                    "Role Description" := HRJobs."Job Purpose";
                    Grade := HRJobs.Grade;
                    Pointer := HRJobs.Pointer;
                    // "Global Dimension 1 Code" := HRJobs."Global Dimension 1 Code";
                    // "Global Dimension 2 Code" := HRJobs."Global Dimension 2 Code";
                    Criticality := HRJobs."Critically Status";
                    // "Department Name" := HRJobs."Global Dimension 2 Name";
                    // "Division Name" := HRJobs."Global Dimension 1 Name";
                    HRJobs.CalcFields("Occupied Positions");
                    "Occupied Position" := HRJobs."Occupied Positions";
                    Vacancies := HRJobs."Vacant Positions";
                end else
                    "Job Description" := '';
            end;
        }
        field(3; "Job Description"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Occupied Position"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(5; "No Posts"; Integer)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if HRJobs.Get("Job Id") then begin
                    HRJobs.CalcFields("Occupied Positions");
                    HRJobs."Vacant Positions" := HRJobs."No. of Positions" - HRJobs."Occupied Positions";

                    if "No Posts" > HRJobs."Vacant Positions" then begin
                        Error('You cannot requisition more than %1 posts', HRJobs."Vacant Positions");
                    end
                    else
                        HRJobs.Modify(true);

                end
            end;
        }
        field(6; "Requisition Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Internal,External,Both';
            OptionMembers = " ",Internal,External,Both;
        }
        field(7; "Employment Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Permanent,Contract,Consultant,Intern,Board';
            OptionMembers = " ",Permanent,Contract,Consultant,Intern,Board;
        }
        field(8; "Reasons For Requisition"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(9; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Pending Approval,Approved,Rejected,Advertised,Non Responsive';
            OptionMembers = New,"Pending Approval",Approved,Rejected,Advertised,"Non Responsive";
        }
        field(10; Type; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,New,Re-Advert,Replacement';
            OptionMembers = " ",New,"Re-Advert",Replacement;
        }
        field(11; "Previous Requisition"; Code[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "Job Requisition"."Requisition No";
        }
        field(12; Closed; Boolean)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(13; "Start Date"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Start Date" < Today then
                    Error('The start date cannot be back-dated');
            end;
        }
        field(14; "Requisition Period"; DateFormula)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if Format("Requisition Period") <> '' then begin
                    TestField("Start Date");
                    "End Date" := CalcDate("Requisition Period", "Start Date");
                end else
                    "End Date" := 0D;
            end;
        }
        field(15; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(16; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(17; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(18; "Created on"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(19; "Date Approved"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(20; "Date Shortlisted"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(21; "Date For Qualification"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(22; "Probation Period"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(23; "Contract Period"; DateFormula)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin

                if Format("Contract Period") <> ' ' then begin
                    EmploymentContract.Get("Contract Type");
                    if EmploymentContract."Contract Type" in [EmploymentContract."Contract Type"::"Long Term"] then
                        if CalcDate("Contract Period", Today) < CalcDate('1Y', Today) then
                            Error('Should be more than one year');

                    EndDate := 0D;
                    EndDate := CalcDate("Contract Period", Today);
                    if EmploymentContract."Contract Type" in [EmploymentContract."Contract Type"::"Short Term"] then
                        if CalcDate("Contract Period", Today) >= CalcDate('1Y', Today) then
                            Error('Should be less than one year');
                end;
            end;
        }
        field(24; Criticality; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'High,Low';
            OptionMembers = High,Low;
        }
        field(25; "Global Dimension 1 Code"; Code[50])
        {
            CaptionClass = '1,1,1';
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
            trigger OnValidate()
            var
                DimensionValue: Record "Dimension Value";
            begin
                DimensionValue.Reset();
                DimensionValue.SetRange("Global Dimension No.", 1);
                DimensionValue.SetRange("Code", Rec."Global Dimension 1 Code");
                if DimensionValue.FindFirst() then
                    "Division Name" := DimensionValue.Name;
            end;
        }
        field(26; "Global Dimension 2 Code"; Code[50])
        {
            CaptionClass = '1,1,2';
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
            trigger OnValidate()
            var
                DimensionValue: Record "Dimension Value";
            begin
                DimensionValue.Reset();
                DimensionValue.SetRange("Global Dimension No.", 2);
                DimensionValue.SetRange("Code", Rec."Global Dimension 2 Code");
                if DimensionValue.FindFirst() then
                    "Department Name" := DimensionValue.Name;
            end;
        }
        field(27; Location; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(5));
        }
        field(28; "Contract Type"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Employment Contract";
        }
        field(29; "Rejection Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(30; "Total Score"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(31; "Is Replacement"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(32; "Replaced Employee"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get("Replaced Employee") then
                    "Employee Name" := Employee."Full Name";
            end;
        }
        field(33; "Employee Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(34; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(35; "Division Name"; Text[150])
        {
            DataClassification = CustomerContent;
        }
        field(36; "Location Name"; Text[150])
        {
            DataClassification = CustomerContent;
        }
        field(37; "Department Name"; Text[150])
        {
            DataClassification = CustomerContent;
        }
        field(38; "Requisition Details"; Text[1000])
        {
            DataClassification = CustomerContent;
        }
        field(39; "Qualification Description"; Text[1000])
        {
            DataClassification = CustomerContent;
        }
        field(40; "Sitting Location"; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Sitting Location".Location;
        }
        field(41; "Role Description"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(42; Grade; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(43; Pointer; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(44; Vacancies; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(45; "Date Advertised"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(46; "Non Responsive"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(89; "Approval Entries"; Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE("Document No." = FIELD("Requisition No")));
            FieldClass = FlowField;
        }
        field(90; "Reporting Date"; Date)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Requisition No")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Requisition No", "Job Id", "Job Description", "Reasons For Requisition")
        {
        }
    }

    trigger OnInsert()
    begin

        if "Requisition No" = '' then begin
            if HumanResourcesSetup.Get then begin
                HumanResourcesSetup.TestField("Job Requisition Nos");
                "Requisition No" := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Job Requisition Nos", Today, true);
            end;
        end;
        if GuiAllowed then begin
            UserSetup.Get(UserId);
            "Created By" := UserSetup."Employee No.";
        end;

        "Created on" := Today;
    end;

    var
        HRJobs: Record "HR Jobs";
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        Employee: Record Employee;
        EmploymentContract: Record "Employment Contract";
        EndDate: Date;
        UserSetup: Record "User Setup";
}

