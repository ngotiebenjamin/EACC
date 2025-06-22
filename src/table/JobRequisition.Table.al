table 52203584 "Job Requisition"
{
    DrillDownPageID = "Advertised Hr Job Requisition";
    LookupPageID = "Advertised Hr Job Requisition";

    fields
    {
        field(1; "Requisition No"; Code[20])
        {
            
        }
        field(2; "Job Id"; Code[20])
        {
            
            TableRelation = "HR Jobs"."Job ID" WHERE(Status = CONST(Approved));

            trigger OnValidate()
            var
            JobApplicationManagement: Codeunit "Job Application Management";
            begin
                if HRJobs.Get("Job Id") then begin
                    "Job Description" := HRJobs."Job Description";
                    "Role Description" := HRJobs."Job Purpose";
                    Grade := HRJobs.Grade;
                    Pointer := HRJobs.Pointer;
                    Criticality := HRJobs."Critically Status";
                    HRJobs.CalcFields("Occupied Positions");
                    "Occupied Position" := HRJobs."Occupied Positions";
                    Vacancies := HRJobs."Vacant Positions";
                    JobApplicationManagement.CopyJobDetailsToRequisition(Rec."Requisition No",Rec."Job Id");
                end else
                    "Job Description" := '';
            end;
        }
        field(3; "Job Description"; Text[100])
        {
            
        }
        field(4; "Occupied Position"; Integer)
        {
            
        }
        field(5; "No Posts"; Integer)
        {
            trigger OnValidate()
            begin
                if HRJobs.Get("Job Id") then begin
                    HRJobs.CalcFields("Occupied Positions");
                    HRJobs."Vacant Positions" := HRJobs.Establishment - HRJobs."Occupied Positions";

                    if "No Posts" > HRJobs."Vacant Positions" then begin
                        Error('You cannot requisition more than %1 posts', HRJobs."Vacant Positions");
                    end
                    else
                        HRJobs.Modify(true);
                        "Requisition Est. Cost" := "Requisition Est. Cost Per Post" * "No Posts";
                end
            end;
        }
        field(6; "Requisition Type"; Option)
        {
         Caption = 'Type of Advert';   
            OptionCaption = ' ,Internal,External,Both';
            OptionMembers = " ",Internal,External,Both;
        }
        field(7; "Employment Type"; Option)
        {
            
            OptionCaption = 'Permanent,Contract';
            OptionMembers = Permanent,Contract;
        }
        field(8; "Reasons For Requisition"; Text[250])
        {
            
        }
        field(9; Status; Option)
        {
            
            OptionCaption = 'New,Pending Approval,Approved,Rejected,Advertised,Non Responsive,Closed';
            OptionMembers = New,"Pending Approval",Approved,Rejected,Advertised,"Non Responsive",Closed;
        }
        field(10; Type; Option)
        {
            
            OptionCaption = ' ,New,Re-Advert,Replacement';
            OptionMembers = " ",New,"Re-Advert",Replacement;
        }
        field(11; "Previous Requisition"; Code[30])
        {
            
            TableRelation = "Job Requisition"."Requisition No";
        }
        field(12; Closed; Boolean)
        {
            
            Editable = false;
        }
        field(13; "Start Date"; Date)
        {
            

            trigger OnValidate()
            begin
                if "Start Date" < Today then
                    Error('The start date cannot be back-dated');
            end;
        }
        field(14; "Requisition Period"; DateFormula)
        {
            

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
            
            Editable = false;
        }
        field(16; "No. Series"; Code[20])
        {
            
        }
        field(17; "Created By"; Code[70])
        {
            
        }
        field(18; "Created on"; Date)
        {
            
        }
        field(19; "Date Approved"; Date)
        {
            
        }
        field(20; "Date Shortlisted"; Date)
        {
            
        }
        field(21; "Date For Qualification"; Date)
        {
            
        }
        field(22; "Probation Period"; DateFormula)
        {
            
        }
        field(23; "Contract Period"; DateFormula)
        {
            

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
            
            OptionCaption = 'High,Low';
            OptionMembers = High,Low;
        }
        field(25; "Global Dimension 1 Code"; Code[50])
        {
            CaptionClass = '1,1,1';
            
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
            
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(5));
        }
        field(28; "Contract Type"; Code[50])
        {
            
            TableRelation = "Employment Contract";
        }
        field(29; "Rejection Comments"; Text[250])
        {
            
        }
        field(30; "Total Score"; Decimal)
        {
            
        }
        field(31; "Is Replacement"; Boolean)
        {
            
        }
        field(32; "Replaced Employee"; Code[20])
        {
            
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get("Replaced Employee") then
                    "Employee Name" := Employee.FullName();
            end;
        }
        field(33; "Employee Name"; Text[70])
        {
            
        }
        field(34; "Employee No"; Code[20])
        {
            
        }
        field(35; "Division Name"; Text[150])
        {
            
        }
        field(36; "Location Name"; Text[150])
        {
            
        }
        field(37; "Department Name"; Text[150])
        {
            
        }
        field(38; "Requisition Details"; Text[1000])
        {
            
        }
        field(39; "Qualification Description"; Text[1000])
        {
            
        }
        field(40; "Sitting Location"; Text[50])
        {
            
            TableRelation = "Sitting Location".Location;
        }
        field(41; "Role Description"; Text[2048])
        {
            
        }
        field(42; Grade; Code[10])
        {
            TableRelation = "Employee Payroll Scales";
            trigger OnValidate()
            begin
                if GuiAllowed then
                if Rec."Employment Category" = '' then
                Message('Please select an employment category.');
                "Requisition Est. Cost Per Post" := PayrollProcessing.GetGradeAmount(Rec."Grade", Rec."Employment Category");
                "Requisition Est. Cost" := "Requisition Est. Cost Per Post" * "No Posts";
            end;
        }
        field(43; Pointer; Code[10])
        {
            
        }
        field(44; Vacancies; Integer)
        {
            
        }
        field(45; "Date Advertised"; Date)
        {
            
        }
        field(46; "Non Responsive"; Boolean)
        {
            
        }
        field(89; "Approval Entries"; Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE("Document No." = FIELD("Requisition No")));
            FieldClass = FlowField;
        }
        field(90; "Reporting Date"; Date)
        {
            trigger OnValidate()
            begin
                if "Reporting Date" < Today then
                    Error('The reporting date cannot be back-dated');
                if"Reporting Date" <= "End Date" then
                    Error(StrSubstNo('The reporting date %1 cannot be before the end of the requisition period. End Date %2', "Reporting Date", "End Date"));
            end;
        }
        field(91;"Requisition Days";Integer)
        {
            trigger OnValidate()
            begin
                Validate("Requisition Period",Factory.DaysToDateFormula(Rec."Requisition Days"));
            end;
        }
        field(92;"Reference No";Text[50])
        {
            
        }
        field(93; "Advert No."; Code[50])
        {
            TableRelation = "Job Advert"."Advert No.";
        }
        field(94;Position;Text[250])
        {
            
        }
        field(95; "Budget Code"; Code[10])
        {
            TableRelation = "G/L Budget Name".Name;
        }
        field(96;"Employment Category";Code[20])
        {
            Caption ='Employment Category';
            TableRelation = "Employee Posting Group".Code;
            trigger OnValidate()
            begin
                "Requisition Est. Cost Per Post" := PayrollProcessing.GetGradeAmount(Rec."Grade", Rec."Employment Category");
                "Requisition Est. Cost" := "Requisition Est. Cost Per Post" * "No Posts";
            end;
        }
        field(97;"Requisition Est. Cost Per Post";Decimal)
        {
            Editable = false;
            DecimalPlaces = 2;
        }
        field(98;"Requisition Est. Cost";Decimal)
        {
            Editable = false;
            Caption = 'Requisition Cost';
            DecimalPlaces = 2;
        }
        field(99;"Closing Time"; Time)
        {
            Caption = 'Closing Time';
            trigger OnValidate()
            begin
             
            end;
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

        "Created on" := WorkDate();
        Rec."Budget Code" := Factory.GetBudgetCode(Rec."Created on");
    end;

    var
        HRJobs: Record "HR Jobs";
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        Employee: Record Employee;
        EmploymentContract: Record "Employment Contract";
        EndDate: Date;
        UserSetup: Record "User Setup";
        Factory: Codeunit IanSoftFactory;
        JobApplicationManagement: Codeunit "Job Application Management";
        PayrollProcessing: Codeunit "Payroll Processing";

    procedure GenerateReferenceNo(): Text[50]
    var
        JobRequisition: Record "Job Requisition";
        RefNo: Integer;
        ReferenceNo: Code[50];
        CompanyInformation: Record "Company Information";
        Abbreviation: Text[50];
    begin
        CompanyInformation.Get();
        Abbreviation := CompanyInformation.Abbreviation;
        RefNo := 0;
        JobRequisition.Reset();
        JobRequisition.SetRange("Advert No.", Rec."Advert No.");
        JobRequisition.SetFilter("Requisition No", '<>%1', Rec."Requisition No");
        if JobRequisition.FindSet() then begin
            RefNo := JobRequisition.Count;
        end;
        RefNo += 1;
        if (Rec."Global Dimension 1 Code" <> '') and (Rec."Global Dimension 2 Code" <> '') then begin
            ReferenceNo := Abbreviation + '/' + Rec."Global Dimension 1 Code" + '/' + Rec."Global Dimension 2 Code" + '/' + Format(RefNo);
            exit(ReferenceNo);
        end;
        if (Rec."Global Dimension 1 Code" <> '') and (Rec."Global Dimension 2 Code" = '') then begin
            ReferenceNo := Abbreviation + '/' + Rec."Global Dimension 1 Code" + '/' + Format(RefNo);
            exit(ReferenceNo);
        end;
        if (Rec."Global Dimension 1 Code" = '') and (Rec."Global Dimension 2 Code" <> '') then begin
            ReferenceNo := Abbreviation + '/' + Rec."Global Dimension 2 Code" + '/' + Format(RefNo);
            exit(ReferenceNo);
        end;
        if (Rec."Global Dimension 1 Code" = '') and (Rec."Global Dimension 2 Code" = '') then begin
            ReferenceNo := Abbreviation + '/' + Format(RefNo);
            exit(ReferenceNo);
        end;
    end;
}

