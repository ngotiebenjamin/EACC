tableextension 52203427 "Employee Ext" extends Employee
{

    fields
    {
        modify("Employee Posting Group")
        {
            trigger OnAfterValidate()
            var
                EmployeePostingGroup: Record "Employee Posting Group";
            begin
                if GuiAllowed then
                    if Rec."Employee Status" = Rec."Employee Status"::New then
                        if xRec."Employee Posting Group" <> '' then
                            if xRec."Employee Posting Group" <> Rec."Employee Posting Group" then
                                if not Confirm('Are you sure you want to change the Employee Posting Group of this employee?', false) then begin
                                    "Employee Posting Group" := xRec."Employee Posting Group";
                                    exit;
                                end;
                Rec."Nature Of Employment" := EmployeePostingGroup."Nature Of Employment";
            end;
        }
        modify(Title)
        {
            TableRelation = Title;

        }
        modify("Birth Date")
        {
            trigger OnAfterValidate()
            begin
                if GuiAllowed then
                    if Rec."Employee Status" = Rec."Employee Status"::New then
                        if xRec."Birth Date" <> 0D then
                            if xRec."Birth Date" <> Rec."Birth Date" then
                                if not Confirm('Are you sure you want to change the Birth Date of this employee?', false) then begin
                                    "Birth Date" := xRec."Birth Date";
                                    exit;
                                end;
                if "Birth Date" = 0D then
                    exit;
                if CalcDate('-18Y', Today) < "Birth Date" then
                    Error('An employee Must be 18 Years and Above');
                Age := GetEmployeeAge();
            end;

        }
        modify("Global Dimension 1 Code")
        {
            trigger OnAfterValidate()
            begin
                if GuiAllowed then
                    if Rec."Employee Status" = Rec."Employee Status"::New then
                        if xRec."Global Dimension 1 Code" <> '' then
                            if xRec."Global Dimension 1 Code" <> Rec."Global Dimension 1 Code" then
                                if not Confirm('Are you sure you want to change the Global Dimension 1 Code of this employee?', false) then begin
                                    "Global Dimension 1 Code" := xRec."Global Dimension 1 Code";
                                    exit;
                                end;
                DimensionValue.Reset();
                DimensionValue.SetRange(Code, "Global Dimension 1 Code");
                DimensionValue.SetRange("Global Dimension No.", 1);
                if DimensionValue.FindFirst() then
                    "Global Dimension 1 Name" := DimensionValue.Name
                else
                    "Global Dimension 1 Name" := '';
                "Directorate Name" := "Global Dimension 1 Name";
                Designation := OrganisationManagement.GenerateDesignation("Job Title", "Global Dimension 1 Code", "Global Dimension 2 Code", "Global Dimension 3 Code");
            end;
        }
        modify("Global Dimension 2 Code")
        {
            TableRelation = "Dimension Value" where("Dimension 1 Link Code" = FIELD("Global Dimension 1 Code"),
                                                   "Dimension Value Type" = CONST(Standard),
                                                   Blocked = CONST(false),
                                                   "Global Dimension No." = CONST(2));
            trigger OnAfterValidate()
            begin
                if GuiAllowed then
                    if Rec."Employee Status" = Rec."Employee Status"::New then
                        if xRec."Global Dimension 2 Code" <> '' then
                            if xRec."Global Dimension 2 Code" <> Rec."Global Dimension 2 Code" then
                                if not Confirm('Are you sure you want to change the Global Dimension 2 Code of this employee?', false) then begin
                                    "Global Dimension 2 Code" := xRec."Global Dimension 2 Code";
                                    exit;
                                end;
                DimensionValue.Reset();
                DimensionValue.SetRange(Code, "Global Dimension 2 Code");
                DimensionValue.SetRange("Global Dimension No.", 2);
                if DimensionValue.FindFirst() then
                    "Department Name" := DimensionValue.Name
                else
                    "Department Name" := '';
                Designation := OrganisationManagement.GenerateDesignation("Job Title", "Global Dimension 1 Code", "Global Dimension 2 Code", "Global Dimension 3 Code");
            end;
        }
        modify("Job Title")
        {
            TableRelation = "HR Jobs" where(Status = const(Approved));
            trigger OnAfterValidate()
            begin
                if GuiAllowed then
                    if Rec."Employee Status" = Rec."Employee Status"::New then
                        if xRec."Job Title" <> '' then
                            if xRec."Job Title" <> Rec."Job Title" then
                                if not Confirm('Are you sure you want to change the Job Title of this employee?', false) then begin
                                    "Job Title" := xRec."Job Title";
                                    exit;
                                end;

                if hrJobs.Get("Job Title") then begin
                    "Job Description" := hrJobs."Job Description";
                    Designation := OrganisationManagement.GenerateDesignation("Job Title", "Global Dimension 1 Code", "Global Dimension 2 Code", "Global Dimension 3 Code");

                end

                else
                    "Job Description" := '';
            end;
        }

        modify(County)
        {
            TableRelation = Counties."County Code";
        }
        modify("First Name")
        {
            trigger OnAfterValidate()
            begin
                "Full Name" := "First Name" + ' ' + "Middle Name" + ' ' + "Last Name";
            end;
        }
        modify("Middle Name")
        {
            trigger OnAfterValidate()
            begin
                "Full Name" := "First Name" + ' ' + "Middle Name" + ' ' + "Last Name";
            end;
        }
        modify("Last Name")
        {
            trigger OnAfterValidate()
            begin
                "Full Name" := "First Name" + ' ' + "Middle Name" + ' ' + "Last Name";
            end;
        }
        modify("Manager No.")
        {
            Caption = 'Supervisor One';
            trigger OnAfterValidate()
            var
                AppraisalHeader: Record "Appraisal Header";
                Employee1, Employee : Record Employee;
            begin
                if GuiAllowed then
                    if Rec."Employee Status" = Rec."Employee Status"::New then
                        if xRec."Manager No." <> '' then
                            if xRec."Manager No." <> Rec."Manager No." then
                                if not Confirm('Are you sure you want to change the Supervisor One of this employee?', false) then begin
                                    "Manager No." := xRec."Manager No.";
                                    exit;
                                end;
                if Employee.Get("Manager No.") then begin
                    "Supervisor One Name" := Employee.FullName();
                    AppraisalHeader.Reset();
                    AppraisalHeader.SetRange("Employee No", Rec."No.");
                    if AppraisalHeader.FindSet() then begin
                        AppraisalHeader.ModifyAll("Supervisor No", "Manager No.", true);
                        if Employee1.Get(Rec."Manager No.") then
                            AppraisalHeader.ModifyAll("Supervisor Name", Employee1."First Name" + ' ' + Employee1."Middle Name" + ' ' + Employee1."Last Name");
                    end;
                    if not GrantApprovers.Get("Manager No.", GrantApprovers.Level::"Supervisor One") then begin
                        GrantApprovers.Init;
                        GrantApprovers."Emp No" := "Manager No.";
                        GrantApprovers.Level := GrantApprovers.Level::"Supervisor One";
                        GrantApprovers.Insert;
                    end;
                end;
            end;
        }
        field(70000; "Full Name"; Text[150])
        {

            Editable = false;
        }
        field(70001; "National ID"; Code[10])
        {


            trigger OnValidate()
            var
                Employee: Record employee;
                HasLower: Boolean;
                HasUpper: Boolean;
                HasNumeric: Boolean;
                KeyLen: Integer;
                i: Integer;
            begin
                IF guiAllowed then
                    if Rec."Employee Status" = Rec."Employee Status"::New then
                        if xRec."National ID" <> '' then
                            if xRec."National ID" <> "National ID" then
                                if not Confirm('Are you sure you want to change the National ID of this employee?', false) then begin
                                    "National ID" := xRec."National ID";
                                    exit;
                                end;
                if Rec."National ID" = '' then
                    exit;

                Employee.Reset();
                Employee.SetRange("National ID", Rec."National ID");
                Employee.SetRange(Status, Employee.Status::Active);
                if Employee.FindFirst() then
                    Error('%1 has this ID number', Employee."Full Name");

                if "National ID" = '' then
                    exit;

                "National ID" := UpperCase("National ID");

                HasLower := false;
                HasUpper := false;
                HasNumeric := false;

                KeyLen := StrLen("National ID");

                for i := 1 to StrLen("National ID") do begin
                    case "National ID"[i] of
                        'A' .. 'Z':
                            HasUpper := true;
                        'a' .. 'z':
                            HasLower := true;
                        '0' .. '9':
                            HasNumeric := true;
                    end;
                end;

                if (HasUpper) or (HasLower) then
                    Error('National ID must be numeric');

                if KeyLen < 6 then
                    Error('Length cannot be less than six characters');
            end;
        }
        field(70002; Age; Text[50])
        {

        }
        field(70003; "Physical Address"; Text[50])
        {

        }
        field(70004; Grade; Code[10])
        {

            TableRelation = "Employee Payroll Scales".Scale;

            trigger OnValidate()
            var
                EmployeePayrollScales: record "Employee Payroll Scales";
            begin
                if GuiAllowed then
                    if Rec."Employee Status" = Rec."Employee Status"::New then
                        if xRec.Grade <> '' then
                            if xRec.Grade <> Rec.Grade then
                                if not Confirm('Are you sure you want to change the Grade of this employee?', false) then begin
                                    Grade := xRec.Grade;
                                    exit;
                                end;
                if Grade = '' then
                    exit;
                if EmployeePayrollScales.Get(Grade) then begin
                    "Notice Period" := EmployeePayrollScales."Notice Period";
                    if "Long Term" then
                        "Inpatient Ward Entitlement" := EmployeePayrollScales."Inpatient Ward Entitlement";
                end;

                if Grade = '' then begin
                    "Payroll Grade" := '';
                    "Payroll Scale" := '';
                    Validate(Pointer, '');
                end;

                if xRec.Grade <> Rec.Grade then begin
                    "Payroll Grade" := '';
                    "Payroll Scale" := '';
                    Validate(Pointer);
                end;


                "Payroll Grade" := Grade + '.' + Pointer;
                "Payroll Scale" := Grade + '.' + Pointer;
            end;
        }
        field(70005; "Nature Of Employment"; Enum "Nature Of Employment")
        {
            Caption = 'Terms of Employment';
            // OptionCaption = ' ,Contract,Permanent,Commissioner,Attachment';
            // OptionMembers = " ",Contract,Permanent,Board,Secondary;
            trigger OnValidate()
            begin
                if GuiAllowed then
                    if Rec."Employee Status" = Rec."Employee Status"::New then
                        if xRec."Nature Of Employment" <> xRec."Nature Of Employment"::" " then
                            if xRec."Nature Of Employment" <> Rec."Nature Of Employment" then
                                if not Confirm('Are you sure you want to change the Terms of Employment of this employee?', false) then begin
                                    "Nature Of Employment" := xRec."Nature Of Employment";
                                    exit;
                                end;
                case Rec."Nature Of Employment" of
                    Rec."Nature Of Employment"::Contract:
                        if Rec."Nature Of Employment" = Rec."Nature Of Employment"::" " then
                            Rec."Type of Employee" := Rec."Type of Employee"::Contract;
                    Rec."Nature Of Employment"::Permanent:
                        Rec."Type of Employee" := Rec."Type of Employee"::Permanent;
                    Rec."Nature Of Employment"::Board:
                        Rec."Type of Employee" := Rec."Type of Employee"::Board;
                    Rec."Nature Of Employment"::Secondary:
                        Rec."Type of Employee" := Rec."Type of Employee"::Seconded;
                end;
            end;
        }
        field(70006; "Global Dimension 1 Name"; Text[70])
        {

        }
        field(70007; "SHIF Number"; Code[35])
        {


            trigger OnValidate()
            var
                Employee: Record employee;
                HasLower: Boolean;
                HasUpper: Boolean;
                HasNumeric: Boolean;
                KeyLen: Integer;
                i: Integer;
            begin
                IF guiAllowed then
                    if Rec."Employee Status" = Rec."Employee Status"::New then
                        if xRec."SHIF Number" <> '' then
                            if xRec."SHIF Number" <> "SHIF Number" then
                                if not Confirm('Are you sure you want to change the SHIF number of this employee?', false) then begin
                                    "SHIF Number" := xRec."SHIF Number";
                                    exit;
                                end;
                if "SHIF Number" = '' then
                    exit;

                Employee.Reset();
                Employee.SetRange("SHIF Number", Rec."SHIF Number");
                Employee.SetRange(Status, Employee.Status::Active);
                if Employee.FindFirst() then
                    Error('%1 has this SHIF number', Employee."Full Name");

                if "SHIF Number" = Format(0) then
                    Error('SHIF No. cannot be 0');

                "SHIF Number" := UpperCase("SHIF Number");

                HasLower := false;
                HasUpper := false;
                HasNumeric := false;

                KeyLen := StrLen("SHIF Number");

                for i := 1 to StrLen("SHIF Number") do begin
                    case "SHIF Number"[i] of
                        'A' .. 'Z':
                            HasUpper := true;
                        'a' .. 'z':
                            HasLower := true;
                        '0' .. '9':
                            HasNumeric := true;
                    end;
                end;

                if (not HasUpper) and (not HasNumeric) and (not HasNumeric) then
                    Error('SHIF No. Must be alphanumeric');
            end;
        }
        field(70008; "NSSF Number"; Code[15])
        {


            trigger OnValidate()
            var
                Employee: Record employee;
                HasLower: Boolean;
                HasUpper: Boolean;
                HasNumeric: Boolean;
                KeyLen: Integer;
                i: Integer;
            begin
                IF guiAllowed then
                    if Rec."Employee Status" = Rec."Employee Status"::New then
                        if xRec."NSSF Number" <> '' then
                            if xRec."NSSF Number" <> "NSSF Number" then
                                if not Confirm('Are you sure you want to change the NSSF number of this employee?', false) then begin
                                    "NSSF Number" := xRec."NSSF Number";
                                    exit;
                                end;

                if "NSSF Number" = '' then
                    exit;

                Employee.Reset();
                Employee.SetRange("NSSF Number", Rec."NSSF Number");
                Employee.SetRange(Status, Employee.Status::Active);
                if Employee.FindFirst() then
                    Error('%1 has this nssf number', Employee."Full Name");

                /*"NSSF Number":=UPPERCASE("NSSF Number");
                
                HasLower:=FALSE;
                HasUpper:=FALSE;
                HasNumeric:=FALSE;
                
                KeyLen := STRLEN("NSSF Number");
                
                FOR i := 1 TO STRLEN("NSSF Number") DO BEGIN
                  CASE "NSSF Number"[i] OF
                    'A'..'Z':
                      HasUpper := TRUE;
                    'a'..'z':
                      HasLower := TRUE;
                    '0'..'9':
                      HasNumeric := TRUE;
                  END;
                END;
                
                IF (HasUpper) OR (HasLower) THEN
                  ERROR('NSSF No. Must be numeric');
                */

            end;
        }
        field(70009; "KRA Number"; Code[15])
        {


            trigger OnValidate()
            var
                Employee: Record employee;
                HasLower: Boolean;
                HasUpper: Boolean;
                HasNumeric: Boolean;
                KeyLen: Integer;
                i: Integer;
            begin
                if GuiAllowed then
                    if Rec."Employee Status" = Rec."Employee Status"::New then
                        if xRec."KRA Number" <> '' then
                            if xRec."KRA Number" <> "KRA Number" then
                                if not Confirm('Are you sure you want to change the KRA number of this employee?', false) then begin
                                    "KRA Number" := xRec."KRA Number";
                                    exit;
                                end;

                if "KRA Number" = '' then
                    exit;
                Employee.Reset();
                Employee.SetRange("KRA Number", Rec."KRA Number");
                Employee.SetRange(Status, Employee.Status::Active);
                if Employee.FindFirst() then
                    Error('%1 has this kra number', Employee."Full Name");

                "KRA Number" := UpperCase("KRA Number");

                HasLower := false;
                HasUpper := false;
                HasNumeric := false;

                KeyLen := StrLen("KRA Number");

                for i := 1 to StrLen("KRA Number") do begin
                    case "KRA Number"[i] of
                        'A' .. 'Z':
                            HasUpper := true;
                        'a' .. 'z':
                            HasLower := true;
                        '0' .. '9':
                            HasNumeric := true;
                    end;
                end;

                if (not HasUpper) or (not HasNumeric) then
                    Error('KRA No. Must be alphanumeric');
                if KeyLen <> 11 then
                    Error('KRA No. Must be 11 Characters');
            end;
        }
        field(70010; "Marital Status"; Option)
        {

            OptionCaption = ' ,Single,Married,Separated,Divorced,Widow(er),Other';
            OptionMembers = " ",Single,Married,Separated,Divorced,"Widow(er)",Other;
        }
        field(70011; "Suspend Leave Application"; Boolean)
        {

        }
        field(70012; "Suspend Pay"; Boolean)
        {

        }
        field(70013; "Date of Leaving"; Date)
        {

        }
        field(70014; Disabled; Boolean)
        {
            Caption = 'Enabled Differently(PWD)';
            trigger OnValidate()
            begin
                if GuiAllowed then
                    if Rec."Employee Status" = Rec."Employee Status"::New then
                        if xRec.Disabled <> Rec.Disabled then
                            if not Confirm('Are you sure you want to change the Disability status of this employee?', false) then begin
                                Disabled := xRec.Disabled;
                                exit;
                            end;
                if not Disabled then
                    "Disability Id" := '';
            end;
        }
        field(70015; "Describe Disability"; Text[250])
        {
            Caption = 'Describe Disability';
        }
        field(70017; "Surrendered Imprest"; Integer)
        {
            CalcFormula = Count("Request Header" WHERE("Employee No." = FIELD("No."),
                                                        "Request Type" = CONST(Imprest),
                                                        Surrendered = CONST(true),
                                                        Status = CONST(Approved),
                                                        Posted = CONST(true)));
            FieldClass = FlowField;
        }
        field(70018; "Unserended Imprest"; Integer)
        {
            CalcFormula = Count("Request Header" WHERE("Employee No." = FIELD("No."),
                                                        "Request Type" = CONST(Imprest),
                                                        Surrendered = CONST(true),
                                                        Status = CONST(Approved),
                                                        Posted = CONST(true)));
            FieldClass = FlowField;
        }
        field(70019; "Cust. Balance (LCY)"; Decimal)
        {
            CalcFormula = Sum("Detailed Employee Ledger Entry"."Amount (LCY)" WHERE("Employee No." = FIELD("No."),
                                                                                     "Initial Entry Global Dim. 1" = FIELD("Global Dimension 1 Filter"),
                                                                                     "Initial Entry Global Dim. 2" = FIELD("Global Dimension 2 Filter"),
                                                                                     "Posting Date" = FIELD("Date Filter")));
            FieldClass = FlowField;
        }
        field(70020; "End of Probation Period"; Date)
        {

        }
        field(70021; "End of Contract Date"; Date)
        {

        }
        field(70022; "Annual Leave Balance"; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('AL'),
                                                                     Closed = CONST(false),
                                                                     "Leave Entry Type" = FILTER(<> Earned)));
            FieldClass = FlowField;
        }
        field(70023; "Martenity Leave Balance"; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('ML'),
                                                                     Closed = CONST(false)));
            FieldClass = FlowField;
        }
        field(70024; "Study Leave Balance"; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('STUDY'),
                                                                     Closed = CONST(false)));
            FieldClass = FlowField;
        }
        field(70025; "Partenity Leave Balance"; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('PT'),
                                                                     Closed = CONST(false)));
            FieldClass = FlowField;
        }
        field(70026; "Compasionate Leave Balance"; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('CL'),
                                                                     Closed = CONST(false)));
            FieldClass = FlowField;
        }
        field(70027; "Compulsory Leave Balance"; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('COMPULSORY'),
                                                                     Closed = CONST(false)));
            FieldClass = FlowField;
        }
        field(70028; "Terminal Leave Balance"; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('TERMINAL'),
                                                                     Closed = CONST(false)));
            FieldClass = FlowField;
        }
        field(70029; "Unpaid Leave Balance"; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('UNPAID'),
                                                                     Closed = CONST(false)));
            FieldClass = FlowField;
        }
        field(70030; "Max Imprest Amount"; Decimal)
        {

        }
        field(70031; "Global Dimension 3 Code"; Code[50])
        {
            CaptionClass = '1,2,3';

            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3),
                                                          Blocked = const(false));

            trigger OnValidate()
            var
                DimensionValue: record "dimension value";
            begin
                DimensionValue.Reset();
                DimensionValue.SetRange("Dimension Code", 'DIVISION');
                DimensionValue.SetRange(Code, "Global Dimension 3 Code");
                if DimensionValue.FindFirst() then
                    "Division Name" := DimensionValue.Name
                else
                    "Division Name" := '';
                Designation := OrganisationManagement.GenerateDesignation("Job Title", "Global Dimension 1 Code", "Global Dimension 2 Code", "Global Dimension 3 Code");
            end;
        }
        field(70032; "Period To Retirement"; Text[50])
        {

        }
        field(70033; "Job Description"; Text[70])
        {

        }
        field(70034; "Service Period"; Text[40])
        {

        }
        field(70035; "Payroll Scale"; Code[10])
        {

            TableRelation = "Employee Payroll Scales".Scale;
        }
        field(70036; "Notice Period"; DateFormula)
        {

        }
        field(70037; "Maximum Applicable Trainings"; Integer)
        {

        }
        field(70038; "Passport Number"; Code[50])
        {


            trigger OnValidate()
            var
                Employee: Record Employee;
            begin
                if "Passport Number" = '' then
                    exit;
                Employee.Reset();
                Employee.SetRange("Passport Number", Rec."Passport Number");
                Employee.SetRange(Status, Employee.Status::Active);
                if Employee.FindFirst() then
                    Error('%1 has this passport number', Employee."Full Name");
            end;
        }
        field(70039; "Reason For Pay Suspension"; Text[200])
        {

        }
        field(70040; "Percentage To Hold"; Decimal)
        {

        }
        field(70041; "Probation Extended By"; DateFormula)
        {

        }
        field(70042; "New Probation Period End Date"; Date)
        {

        }
        field(70043; "Reasons For Extension"; Text[250])
        {

        }
        field(70044; "County of Origin"; Text[50])
        {

            TableRelation = Counties.County;
        }
        field(70045; "User ID"; Code[50])
        {
            Caption = 'User ID';

            TableRelation = "User Setup"."User ID";

            trigger OnLookup()
            var
                UserMgt: Codeunit "User Management";
            begin
            end;
        }
        field(70046; "Probation Status"; Option)
        {

            OptionCaption = ' ,On Probation,Terminated,Confirmed,Extended';
            OptionMembers = " ","On Probation",Terminated,Confirmed,Extended;

            trigger OnValidate()
            var
                EmployeePayrollScales: record "Employee Payroll Scales";
            begin
                if "Probation Status" in ["Probation Status"::"On Probation", "Probation Status"::Extended] then begin
                    EmployeePayrollScales.Get(Grade);
                    "Notice Period" := EmployeePayrollScales."Probation Notice Period";
                end;

                if "Probation Status" in ["Probation Status"::Confirmed] then begin
                    if EmployeePayrollScales.Get(Grade) then
                        "Notice Period" := EmployeePayrollScales."Notice Period";
                end;
            end;
        }
        field(70047; "Probation Period Extended"; Boolean)
        {

        }
        field(70048; "Payroll Number"; Code[50])
        {

        }
        field(70049; "Board Member"; Boolean)
        {

        }
        field(70050; "Sub-County"; Text[50])
        {

            TableRelation = "Sub-Counties"."Sub-County" WHERE(County = FIELD("County of Origin"));
        }
        field(70051; "Approval Entries"; Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE("Document No." = FIELD("No.")));
            FieldClass = FlowField;
        }
        field(70052; Location; Text[50])
        {

        }
        field(70053; "Sub-Location"; Text[50])
        {
        }
        field(70054; Village; Text[50])
        {
        }
        field(70055; "Medical Limit Amount"; Decimal)
        {
            CalcFormula = Sum("Medical Ledger Entries".Amount WHERE("Employee No." = FIELD("No."),
                                                                     Closed = CONST(false),
                                                                     "Medical Entry Type" = CONST(OpeinigBalance)));
            FieldClass = FlowField;
        }
        field(70056; "Payment Methods"; Code[30])
        {

            TableRelation = "Payment Method".Code;
        }
        field(70057; "Child Adoption"; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('CHILD ADOPTION'),
                                                                     Closed = CONST(false)));
            FieldClass = FlowField;
        }
        field(70058; Sports; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('SPORTS'),
                                                                     Closed = CONST(false)));
            FieldClass = FlowField;
        }
        field(70059; Training; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('TRAINING'),
                                                                     Closed = CONST(false)));
            FieldClass = FlowField;
        }
        field(70060; Special; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('SPECIAL'),
                                                                     Closed = CONST(false)));
            FieldClass = FlowField;
        }
        field(70070; "Location Code"; Code[30])
        {

            TableRelation = Location.Code;
        }
        field(70071; "Grant Approver"; Code[20])
        {

            TableRelation = Employee;

            trigger OnValidate()
            var
                Employee: record Employee;
                GrantApprovers: record "Grant Approvers";
            begin
                if xRec."Grant Approver" <> Rec."Grant Approver" then begin
                    if xRec."Grant Approver" <> '' then begin
                        Employee.Reset();
                        Employee.SetRange("Grant Approver", xRec."Grant Approver");
                        if not Employee.FindFirst() then
                            if GrantApprovers.Get(xRec."Grant Approver", GrantApprovers.Level::"Grant Approver") then
                                GrantApprovers.Delete;
                    end;

                    if (xRec."Grant Approver" = '') and (Rec."Grant Approver" <> '') then begin
                        if not GrantApprovers.Get("Grant Approver", GrantApprovers.Level::"Grant Approver") then begin
                            GrantApprovers.Init;
                            GrantApprovers."Emp No" := "Grant Approver";
                            GrantApprovers.Level := GrantApprovers.Level::"Grant Approver";
                            GrantApprovers.Insert;
                        end;
                    end;

                    if (xRec."Grant Approver" <> '') and (Rec."Grant Approver" <> '') then begin
                        if not GrantApprovers.Get("Grant Approver", GrantApprovers.Level::"Grant Approver") then begin
                            GrantApprovers.Init;
                            GrantApprovers."Emp No" := "Grant Approver";
                            GrantApprovers.Level := GrantApprovers.Level::"Grant Approver";
                            GrantApprovers.Insert;
                        end;
                    end;
                end;

                if Employee.Get("Grant Approver") then
                    "Grant Approver Name" := Employee.FullName();
            end;
        }
        field(70072; ProfileID; Code[20])
        {

        }
        field(70073; "Employee Category"; Text[50])
        {

        }
        field(70074; Pointer; Code[20])
        {
            Caption = 'Salary Step';

            TableRelation = "Salary Scale Pointers".Step WHERE(Scale = FIELD(Grade),
                                                                "Employee Posting group" = FIELD("Employee Posting group"));
            //This property is currently not supported
            //TestTableRelation = false;
            // ValidateTableRelation = false;

            trigger OnValidate()
            var
                PayrollEmployeeTransaction: record "Payroll Employee Transaction";
                PayrollSalaryCard: record "Payroll Salary Card";
                IncomeDeductionConfiguration: record "Income/Deduction Configuration";
                SalaryScalePointers: record "Salary Scale Pointers";
                IncomeDeductionConfigurationb: record "Income/Deduction Configuration";
                PayrollEmployeeTransactionb: record "Payroll Employee Transaction";
            begin
                if GuiAllowed then
                    if Rec."Employee Status" = Rec."Employee Status"::New then
                        if xRec.Pointer <> '' then
                            if xRec.Pointer <> Rec.Pointer then
                                if not Confirm('Are you sure you want to change the Salary Step of this employee?', false) then begin
                                    Pointer := xRec.Pointer;
                                    exit;
                                end;
                if Grade = '' then
                    exit;
                if (Rec.Pointer <> xRec.Pointer) and (xRec.Pointer <> '') then begin
                    if not Confirm('You are about to change the grade of Employee ' + Format("No." + ':' + "Full Name") +
                                    '\ The impact of doing this will be \' +
                                    '\ 1. Payroll Earnings and deductions only related to the previous pointer will be replaced' +
                                     'with earnings and deductions of new notch' +
                                     '\ 2. Basic pay of the employee will be replaced with the basic pay linked to the new notch' +
                                     '\ Do you still wish to continue?') then begin
                        Grade := xRec.Pointer;
                        Rec.Modify(true);
                        exit;
                    end;
                end;

                if (Rec.Pointer = '') and (xRec.Pointer <> '') then begin
                    if PayrollSalaryCard.Get("No.") then begin
                        PayrollSalaryCard."Basic Pay" := 0;
                        PayrollSalaryCard."Pays SHIF" := false;
                        PayrollSalaryCard."Pays NSSF" := false;
                        PayrollSalaryCard."Pays PAYE" := false;
                        PayrollSalaryCard.Modify(true);
                    end;

                    PayrollEmployeeTransaction.Reset();
                    PayrollEmployeeTransaction.SetRange("Employee Code", "No.");
                    //    IF PayrollEmployeeTransaction.FINDSET THEN
                    //      PayrollEmployeeTransaction.DELETEALL;
                end;

                if (Rec.Pointer <> xRec.Pointer) then begin
                    if PayrollSalaryCard.Get("No.") then begin
                        PayrollSalaryCard."Basic Pay" := 0;
                        PayrollSalaryCard."Pays SHIF" := false;
                        PayrollSalaryCard."Pays NSSF" := false;
                        PayrollSalaryCard."Pays PAYE" := false;
                        PayrollSalaryCard.Modify(true);
                    end;


                    IncomeDeductionConfiguration.Reset();
                    IncomeDeductionConfiguration.SetRange(Scale, Grade);
                    //IncomeDeductionConfiguration.SetRange(Step, Rec.Pointer);
                    if IncomeDeductionConfiguration.FindSet then begin
                        repeat
                            PayrollEmployeeTransaction.Reset();
                            PayrollEmployeeTransaction.SetRange("Employee Code", "No.");
                            PayrollEmployeeTransaction.SetRange("Transaction Code", IncomeDeductionConfiguration."Transaction Code");
                        // IF PayrollEmployeeTransaction.FIND('-') THEN
                        // PayrollEmployeeTransaction.DELETEALL;
                        until IncomeDeductionConfiguration.Next = 0;
                    end;

                end;


                if SalaryScalePointers.Get(Grade, Pointer, Rec."Employee Posting Group") then begin
                    if PayrollSalaryCard.Get("No.") then begin
                        PayrollSalaryCard."Basic Pay" := SalaryScalePointers."Basic Pay";
                        if not Disabled then begin
                            PayrollSalaryCard."Pays SHIF" := true;
                            PayrollSalaryCard."Pays NSSF" := true;
                            PayrollSalaryCard."Pays PAYE" := true;
                        end;
                        PayrollSalaryCard.Modify(true);
                    end;
                    if not PayrollSalaryCard.Get("No.") then begin
                        PayrollSalaryCard.Init;
                        PayrollSalaryCard.Validate("Employee Code", "No.");
                        if not Disabled then begin
                            PayrollSalaryCard."Pays SHIF" := true;
                            PayrollSalaryCard."Pays NSSF" := true;
                            PayrollSalaryCard."Pays PAYE" := true;
                        end;
                        PayrollSalaryCard."Basic Pay" := SalaryScalePointers."Basic Pay";
                        PayrollSalaryCard.Insert(true);
                    end;
                    IncomeDeductionConfiguration.Reset();
                    IncomeDeductionConfiguration.SetRange(Scale, Grade);
                    //IncomeDeductionConfiguration.SetRange(Step, Rec.Pointer);
                    if IncomeDeductionConfiguration.FindSet then begin
                        repeat
                            PayrollEmployeeTransaction.Init;
                            PayrollEmployeeTransaction."Employee Code" := "No.";
                            PayrollEmployeeTransaction.Validate("Employee Code");
                            PayrollEmployeeTransaction."Transaction Code" := IncomeDeductionConfiguration."Transaction Code";
                            PayrollEmployeeTransaction.Validate("Transaction Code");
                            PayrollEmployeeTransaction.Validate(Amount, IncomeDeductionConfiguration.Amount);
                            if PayrollEmployeeTransactionb.Get(PayrollEmployeeTransaction."Employee Code",
                                                               PayrollEmployeeTransaction."Transaction Code", PayrollEmployeeTransaction."Payroll Period", PayrollEmployeeTransaction."Period Month", PayrollEmployeeTransaction."Period Year") then begin
                                PayrollEmployeeTransactionb."Amount" := IncomeDeductionConfiguration.Amount;
                                PayrollEmployeeTransactionb.Modify(true);
                            end else
                                PayrollEmployeeTransaction.Insert(true);

                        until IncomeDeductionConfiguration.Next = 0;
                    end;
                end;

                "Payroll Grade" := Grade + '.' + Pointer;
                "Payroll Scale" := Grade + '.' + Pointer;
            end;
        }
        field(70075; "Medical Card"; Code[50])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                Employee: Record Employee;
            begin
                if "Medical Card" <> '' then begin
                    Employee.reset();
                    Employee.SetRange("Medical Card", Rec."Medical Card");
                    IF Employee.FindFirst() then begin
                        Error('The Medical card number exists for employee %1', Employee."No.");
                    end;
                end;
            end;
        }
        field(70076; Position; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Employee Positions"."Position Code" where("Job Grade" = field("Job Title"));
            trigger OnValidate()
            var
                EmployeePositions: Record "Employee Positions";
            begin
                if EmployeePositions.Get(Position) then begin
                    "Position Name" := EmployeePositions."Position Name";
                end else
                    if Position = '' then
                        "Position Name" := '';
            end;
        }
        field(70077; "Position Name"; Text[150])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(71000; "Ethnic Origin"; Text[50])
        {

            TableRelation = Tribes;
        }
        field(71001; "Driving License"; Code[50])
        {

        }
        field(71002; "Personal E-mail"; Text[70])
        {
            ExtendedDatatype = EMail;

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                MailManagement.ValidateEmailAddressField("E-Mail");
            end;
        }
        field(71003; "Reimbursed Leave Days"; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('AL'),
                                                                     Closed = CONST(false),
                                                                     "Leave Action" = CONST(Reimbursement)));
            FieldClass = FlowField;
        }
        field(71004; "Allocated Leave Days"; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('AL'),
                                                                     Closed = CONST(false),
                                                                     "Leave Action" = FILTER(Entitlement | "Opening Balance")));
            FieldClass = FlowField;
        }
        field(71005; "Total Leave Days Taken"; Decimal)
        {
            CalcFormula = - Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                      "Posting Date" = FIELD("Date Filter"),
                                                                      "Leave Type" = CONST('AL'),
                                                                      Closed = CONST(false),
                                                                      "Leave Action" = CONST(Application)));
            FieldClass = FlowField;
        }
        field(71006; "Type of Employee"; Option)
        {

            OptionCaption = 'Permanent,Contract,Secondnment,Attachment,Intern,Casual,Short Term,Commissioner';
            OptionMembers = Permanent,Contract,Secondment,Seconded,Intern,Casual,"Short Term",Board;
            trigger OnValidate()
            begin
                case Rec."Type of Employee" of
                    Rec."Type of Employee"::Permanent:
                        Rec."Nature Of Employment" := Rec."Nature Of Employment"::Permanent;
                    Rec."Type of Employee"::Contract:
                        begin
                            if Rec."Nature Of Employment" <> Rec."Nature Of Employment"::Board then
                                Rec."Nature Of Employment" := Rec."Nature Of Employment"::Contract;
                        end;
                    Rec."Type of Employee"::Secondment:
                        Rec."Nature Of Employment" := Rec."Nature Of Employment"::Contract;
                    Rec."Type of Employee"::Seconded:
                        Rec."Nature Of Employment" := Rec."Nature Of Employment"::Secondary;
                    Rec."Type of Employee"::Board:
                        Rec."Nature Of Employment" := Rec."Nature Of Employment"::Board;
                end;
            end;
        }
        field(71007; Religion; Code[50])
        {

            TableRelation = Religions.Religion;
        }
        field(71008; "Health Conditions"; Text[250])
        {

        }
        field(71009; "Date of joining Medical Scheme"; Date)
        {

        }
        field(71010; Currency; Code[20])
        {

            TableRelation = Currency;
        }
        field(71011; "Bank Code"; Code[10])
        {

            TableRelation = "Kenya Bank Codes"."Bank Code";

            trigger OnValidate()
            var
                KenyaBankCodes: Record "Kenya Bank Codes";
            begin
                if GuiAllowed then
                    if Rec."Employee Status" = Rec."Employee Status"::New then
                        if xRec."Bank Code" <> '' then
                            if xRec."Bank Code" <> Rec."Bank Code" then
                                if not Confirm('Are you sure you want to change the Bank of this employee?', false) then begin
                                    "Bank Code" := xRec."Bank Code";
                                    exit;
                                end;

                if "Bank Code" = '' then
                    exit;
                if KenyaBankCodes.Get("Bank Code") then
                    "Bank Name" := KenyaBankCodes."Bank Name";
            end;
        }
        field(71012; "Bank Name"; Text[130])
        {
            FieldClass = flowfield;
            CalcFormula = Lookup("Kenya Bank Codes"."Bank Name" WHERE("Bank Code" = FIELD("Bank Code")));
            TableRelation = "Kenya Bank Codes"."Bank Name";
        }
        field(71013; "Branch Name"; Text[70])
        {

            Editable = false;
        }
        field(71014; "Active Contract Code"; Code[50])
        {
            CalcFormula = Lookup("Employee Contract Details"."Contract Code" WHERE("Employee No" = FIELD("No."),
                                                                                    "Contract Status" = CONST(Active)));
            FieldClass = FlowField;
            TableRelation = "Employment Contract".Code;
        }
        field(71015; "Contract Start Date"; Date)
        {
            CalcFormula = Lookup("Employee Contract Details"."Contract Start Date" WHERE("Employee No" = FIELD("No."),
                                                                                          "Contract Status" = CONST(Active)));
            FieldClass = FlowField;
        }
        field(71016; "Contract End Date"; Date)
        {
            CalcFormula = Lookup("Employee Contract Details"."Contract End Date" WHERE("Employee No" = FIELD("No."),
                                                                                        "Contract Status" = CONST(Active)));
            FieldClass = FlowField;
        }
        field(71017; "Disability Id"; Code[30])
        {

        }
        field(71019; "Global Dimension 4 Code"; Code[50])
        {
            //CaptionClass = '1,2,4';

            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(4),
                                                          "Dimension Value Type" = CONST(Standard),
                                                          Blocked = CONST(false),
                                                          "Dimension 3 Link Code" = FIELD("Global Dimension 3 Code"));

            trigger OnValidate()
            var
                DimensionValue: record "Dimension Value";
            begin
                DimensionValue.Reset();
                DimensionValue.SetRange("Dimension Code", 'UNIT');
                DimensionValue.SetRange(Code, "Global Dimension 4 Code");
                if DimensionValue.FindFirst() then
                    "Unit Name" := DimensionValue.Name;
            end;
        }
        field(71020; "Payroll Grade"; Code[10])
        {

        }
        field(71021; "Long Term"; Boolean)
        {

        }
        field(71022; "Supervisor Two"; Code[20])
        {

            TableRelation = Employee;

            trigger OnValidate()
            var
                Employee: Record Employee;
                GrantApprovers: record "Grant Approvers";
                AppraisalHeader: record "Appraisal Header";
            begin

                if xRec."Supervisor Two" <> Rec."Supervisor Two" then begin
                    if xRec."Supervisor Two" <> '' then begin
                        Employee.Reset();
                        Employee.SetRange("Supervisor Two", xRec."Supervisor Two");
                        if not Employee.FindFirst() then
                            if GrantApprovers.Get(xRec."Supervisor Two", GrantApprovers.Level::OverView) then
                                GrantApprovers.Delete;
                    end;

                    if (xRec."Supervisor Two" = '') and (Rec."Supervisor Two" <> '') then begin
                        if not GrantApprovers.Get("Supervisor Two", GrantApprovers.Level::OverView) then begin
                            GrantApprovers.Init;
                            GrantApprovers."Emp No" := "Supervisor Two";
                            GrantApprovers.Level := GrantApprovers.Level::OverView;
                            GrantApprovers.Insert;
                        end;
                    end;

                    if (xRec."Supervisor Two" <> '') and (Rec."Supervisor Two" <> '') then begin
                        if not GrantApprovers.Get("Supervisor Two", GrantApprovers.Level::OverView) then begin
                            GrantApprovers.Init;
                            GrantApprovers."Emp No" := "Supervisor Two";
                            GrantApprovers.Level := GrantApprovers.Level::OverView;
                            GrantApprovers.Insert;
                        end;
                    end;
                end;

                if Employee.Get("Supervisor Two") then
                    "Supervisor[2] Name" := Employee.FullName();

                if Rec."Supervisor Two" <> '' then begin
                    AppraisalHeader.Reset();
                    //AppraisalHeader.SETRANGE("Supervisor Two",xRec."Supervisor Two");
                    AppraisalHeader.SetRange("Employee No", Rec."No.");
                    AppraisalHeader.SetFilter("EY Appraisal Status", '<>%1', AppraisalHeader."EY Appraisal Status"::Closed);
                    if AppraisalHeader.FindFirst() then begin
                        repeat
                            AppraisalHeader.Validate("Supervisor Two", Rec."Supervisor Two");
                            AppraisalHeader.Modify(true);
                        until AppraisalHeader.Next = 0;
                    end;
                end;
            end;
        }
        field(71023; "Alternative Phone No."; Code[13])
        {


            trigger OnValidate()
            var
                Employee: Record employee;
                HasLower: Boolean;
                HasUpper: Boolean;
                HasNumeric: Boolean;
                KeyLen: Integer;
                i: Integer;
            begin
                if "Alternative Phone No." = '' then
                    exit;

                "Alternative Phone No." := UpperCase("Alternative Phone No.");

                HasLower := false;
                HasUpper := false;
                HasNumeric := false;

                KeyLen := StrLen("Alternative Phone No.");

                for i := 1 to StrLen("Phone No.") do begin
                    case "Alternative Phone No."[i] of
                        'A' .. 'Z':
                            HasUpper := true;
                        'a' .. 'z':
                            HasLower := true;
                        '0' .. '9':
                            HasNumeric := true;
                    end;
                end;

                if (HasUpper) or (HasLower) then
                    Error('Phone Number must be numeric');
            end;
        }
        field(71024; "Global Dimension 5 Code"; Code[50])
        {
            CaptionClass = '1,2,5';

            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(5),
                                                          "Dimension Value Type" = CONST(Standard),
                                                          Blocked = CONST(false));
        }
        field(71025; "Covered Medically"; Option)
        {

            Editable = false;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(71026; "Global Dimension 6 Code"; Code[50])
        {
            Caption = 'Payroll Type';

            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(6),
                                                          "Dimension Value Type" = CONST(Standard),
                                                          Blocked = CONST(false));
        }
        field(71027; "Probation Period"; DateFormula)
        {


            trigger OnValidate()
            begin
                //EVALUATE("Probation Period",ProbationDurationText);
                if Format("Probation Period") = '' then
                    exit;
                "End of Probation Period" := CalcDate("Probation Period", "Employment Date");
                "End of Probation Period" := CalcDate('-1D', "End of Probation Period");
            end;
        }
        field(71028; "Flout 1/3 Rule"; Boolean)
        {

        }
        field(71029; "Inpatient Word Entitlment"; Option)
        {

            Editable = false;
            OptionCaption = ' ,General,Semi Private,Private';
            OptionMembers = " ",General,"Semi Private",Private;
        }
        field(71030; "Sick Leave Balance"; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('SICK'),
                                                                     Closed = CONST(false)));
            FieldClass = FlowField;
        }
        field(71031; "Inpatient Ward Entitlement"; Option)
        {

            OptionCaption = ' ,General,Semi Private,Private';
            OptionMembers = " ",General,"Semi Private",Private;
        }
        field(71032; "Supervisor One Name"; Text[70])
        {

            Editable = false;
        }
        field(71033; "Supervisor[2] Name"; Text[70])
        {

            Editable = false;
        }
        field(71034; "Grant Approver Name"; Text[70])
        {

            Editable = false;
        }
        field(71035; "Division Name"; Text[100])
        {

        }
        field(71036; "Department Name"; Text[70])
        {

        }
        field(71037; "Directorate Name"; Text[70])
        {

        }
        field(71038; "Unit Name"; Text[70])
        {

        }
        field(71039; "Dont Pay Gratuity"; Boolean)
        {

        }
        field(71040; "Created By"; Code[70])
        {

        }
        field(71041; "Is HOD"; Boolean)
        {
            CalcFormula = Exist("User Setup" WHERE("Employee No." = FIELD("No."),
                                                    "Head of Department" = FILTER(<> '')));
            FieldClass = FlowField;
        }
        field(71042; "Serving Notice"; Boolean)
        {

        }
        field(71043; "Start of Notice"; Date)
        {

        }
        field(71044; "End of Notice"; Date)
        {

        }
        field(71045; Budy; Code[20])
        {

            TableRelation = Employee."No." WHERE("Global Dimension 2 Code" = FIELD("Global Dimension 2 Code"));
        }
        field(71046; "Earned Leave Days"; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('AL'),
                                                                     Closed = CONST(false),
                                                                     "Leave Entry Type" = FILTER(Earned)));
            FieldClass = FlowField;
        }
        field(71047; "Under Disciplinary"; Boolean)
        {

        }
        field(71048; "Employee Status"; option)
        {
            InitValue = New;
            OptionMembers = Active,Inactive,Terminated,OnLeave,New,"Pending Approval","Pending Final Payment","Out of Office";
            trigger OnValidate()
            var
                PayrollSalaryCard: Record "Payroll Salary Card";
            begin
                case Rec."Employee Status" of
                    Rec."Employee Status"::Active:
                        Rec."Status" := Rec."Status"::Active;
                    Rec."Employee Status"::Inactive:
                        Rec."Status" := Rec."Status"::Inactive;
                    Rec."Employee Status"::Terminated:
                        Rec."Status" := Rec."Status"::Terminated;
                    Rec."Employee Status"::OnLeave:
                        Rec."Status" := Rec."Status"::Active;
                    Rec."Employee Status"::New:
                        Rec."Status" := Rec."Status"::Inactive;
                end;
                if Rec."Employee Status" = Rec."Employee Status"::Active then begin
                    if not PayrollSalaryCard.Get("No.") then begin
                        PayrollSalaryCard.Init;
                        PayrollSalaryCard.Validate("Employee Code", "No.");
                        PayrollSalaryCard."Basic Pay" := 0;
                        PayrollSalaryCard."Pays SHIF" := true;
                        if Rec."Nature Of Employment" = Rec."Nature Of Employment"::Permanent then PayrollSalaryCard."Pays NSSF" := false;
                        PayrollSalaryCard."Pays NSSF" := true;
                        PayrollSalaryCard."Pays PAYE" := true;
                        PayrollSalaryCard.Insert(true);
                    end;
                end
            end;
        }
        field(71049; "Branch Code"; Code[20])
        {
            TableRelation = "Kenya Bank Branches"."Code" where("Bank Code" = field("Bank Code"));
            trigger OnValidate()
            var
                Branches: Record "Kenya Bank Branches";
            begin
                Branches.Reset();
                Branches.SetRange("Bank Code", Rec."Bank Code");
                Branches.SetRange("Code", Rec."Branch Code");
                if Branches.FindFirst() then
                    "Branch Name" := Branches."Branch Name";
            end;
        }
        field(71050; "Pay Period Filter"; Date)
        {
            TableRelation = "Payroll Periods"."Start Date";
            FieldClass = FlowFilter;
        }
        field(71051; "Basic Pay"; Decimal)
        {
            // CalcFormula = lookup("Payroll Salary Card"."Basic Pay" where("Employee Code" = field("No.")));
            CalcFormula = sum("Payroll Period Transaction".Amount WHERE("Employee Code" = field("No.")
                                                                      , "Transaction Code" = filter('BPAY')
                                                                      , "Payroll Period" = field("Pay Period Filter")
                                                                      ));
            FieldClass = FlowField;
        }
        field(71052; "Gross Pay"; Decimal)
        {
            CalcFormula = sum("Payroll Period Transaction".Amount WHERE("Employee Code" = field("No.")
                                                                      , "Transaction Code" = filter('GPAY')
                                                                      , "Payroll Period" = field("Pay Period Filter")
                                                                      ));
            FieldClass = FlowField;
        }
        field(71053; "Regular Pay"; Decimal)
        {
            CalcFormula = sum("Payroll Period Transaction".Amount WHERE("Employee Code" = field("No."),
                                                                      "Transaction Code" = Const('REGPAY'),
                                                                      "Payroll Period" = field("Pay Period Filter")));
            FieldClass = FlowField;
        }
        field(71054; "Taxable Pay"; Decimal)
        {
            CalcFormula = sum("Payroll Period Transaction".Amount WHERE("Employee Code" = field("No."),
                                                                      "Transaction Code" = Const('TXBP'),
                                                                      "Payroll Period" = field("Pay Period Filter")));
            FieldClass = FlowField;
        }
        field(71055; Designation; Text[300])
        {

        }
        field(71056; "Parent Employer Basic Pay"; Decimal)
        {

        }
        field(71057; "Last Gratuity Payment Date"; Date)
        {

        }
        field(71058; "NHIF No."; Code[50])
        {

        }
        field(71059; "Exemption Certificate Number"; Code[50])
        {

        }
        field(71060; "Exemption Cert Expiry Date"; Date)
        {
            Caption = 'Exemption Certificate Expiry Date';
        }
        field(71061; "Net Pay"; Decimal)
        {
            CalcFormula = Lookup("Payroll Period Transaction".Amount WHERE("Employee Code" = FIELD("No."),
                                                                        "Transaction Code" = FILTER('NPAY'),
                                                                        "Payroll Period" = field("Pay Period Filter")));
            FieldClass = FlowField;
        }
        field(71062; "Leave Balance Brought Forward"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('AL'),
                                                                     Closed = CONST(false),
                                                                     "Leave Action" = FILTER("Balance Brought Forward")));
        }
        field(71063; "Leave Commutted"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('AL'),
                                                                     Closed = CONST(false),
                                                                     "Leave Action" = FILTER(Commutted)));
        }
        field(71064; "Total Deduction"; Decimal)
        {
            CalcFormula = Sum("Payroll Period Transaction".Amount WHERE("Employee Code" = FIELD("No."),
                                                                      "Transaction Code" = FILTER('TOT-DED'),
                                                                      "Payroll Period" = field("Pay Period Filter")));
            FieldClass = FlowField;
        }
        field(71065; "Basic Salary"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Payroll Salary Card"."Basic Pay" WHERE("Employee Code" = FIELD("No.")));
        }
        field(71066; Station; Code[50])
        {
            TableRelation = Station;
        }
        field(71067; "Date of Increment"; Date)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key6; "Global Dimension 1 Code", "Global Dimension 2 Code")
        {
        }
    }

    trigger OnDelete()
    var
        AlternativeAddr: Record "Alternative Address";
        EmployeeQualification: Record "Employee Qualification";
        Relative: Record "Employee Relative";
        EmployeeAbsence: Record "Employee Absence";
        MiscArticleInformation: Record "Misc. Article Information";
        ConfidentialInformation: Record "Confidential Information";
        HumanResComment: Record "Human Resource Comment Line";
    begin
        Error('You cannot delete an employee record. Instead, you can set the Employee Status to Inactive or Terminated.');
        AlternativeAddr.SetRange("Employee No.", "No.");
        AlternativeAddr.DeleteAll;

        EmployeeQualification.SetRange("Employee No.", "No.");
        EmployeeQualification.DeleteAll;

        Relative.SetRange("Employee No.", "No.");
        Relative.DeleteAll;

        EmployeeAbsence.SetRange("Employee No.", "No.");
        EmployeeAbsence.DeleteAll;

        MiscArticleInformation.SetRange("Employee No.", "No.");
        MiscArticleInformation.DeleteAll;

        ConfidentialInformation.SetRange("Employee No.", "No.");
        ConfidentialInformation.DeleteAll;

        HumanResComment.SetRange("No.", "No.");
        HumanResComment.DeleteAll;

        DimMgt.DeleteDefaultDim(DATABASE::Employee, "No.");
    end;

    trigger OnInsert()
    var
        HumanResSetup: Record "Human Resources Setup";

        DimMgts: Codeunit DimensionManagement;

    begin
        "Last Modified Date Time" := CurrentDateTime;
        "Created By" := UserId;

    End;

    trigger OnModify()
    var
        Confirmmanagement: Codeunit "Confirm Management";

    begin
        // if Confirmmanagement.GetResponseOrDefault('D') then begin

        // end;

        "Last Modified Date Time" := CurrentDateTime;
        "Last Date Modified" := Today;
        if Res.ReadPermission then
            EmployeeResUpdate.HumanResToRes(xRec, Rec);
        if SalespersonPurchaser.ReadPermission then
            EmployeeSalespersonUpdate.HumanResToSalesPerson(xRec, Rec);
        UpdateSearchName;
    end;

    trigger OnRename()
    var
        EmployeeBeneficiaries: Record "Employee Beneficiaries";
        EmployeeProffesionalBodies: Record "Employee Proffesional Bodies";
        EmployeeEmergencyContacts: Record "Employee Emergency Contacts";
        EmployeeRelative: Record "Employee Relative";
        EmployeeDepandants: Record "Employee Depandants";
        HumanResourcesSetup: Record "Human Resources Setup";
        EmployeeContractDetails: Record "Employee Contract Details";
        EmployeeDonors: Record "Employee Donors";
        AlternativeAddress: Record "Alternative Address";
        EmployeeQualification: Record "Employee Qualification";
        EmployeeWorkHistory: Record "Employee Work History";
    begin
        DimMgt.RenameDefaultDim(DATABASE::Employee, xRec."No.", "No.");
        "Last Modified Date Time" := CurrentDateTime;
        "Last Date Modified" := Today;
        UpdateSearchName;



        EmployeeBeneficiaries.Reset();
        EmployeeBeneficiaries.SetRange("Employee No.", xRec."No.");
        if EmployeeBeneficiaries.FindSet then begin
            repeat
                EmployeeBeneficiaries.Rename(EmployeeBeneficiaries."No.", Rec."No.");
            until EmployeeBeneficiaries.Next = 0;
        end;

        EmployeeContractDetails.Reset();
        EmployeeContractDetails.SetRange("Employee No", xRec."No.");
        if EmployeeContractDetails.FindSet then begin
            repeat
                EmployeeContractDetails.Rename(Rec."No.", EmployeeContractDetails."Line No");
                EmployeeDonors.Reset();
                EmployeeDonors.SetRange("Employee No", xRec."No.");
                if EmployeeDonors.FindSet then begin
                    repeat
                        EmployeeDonors.Rename(Rec."No.", EmployeeDonors."Donor Code", EmployeeContractDetails."Line No", EmployeeContractDetails."Contract Code");
                    until EmployeeDonors.Next = 0;
                end;
            until EmployeeContractDetails.Next = 0;
        end;

        EmployeeDepandants.Reset();
        EmployeeDepandants.SetRange("Employee No.", xRec."No.");
        if EmployeeDepandants.FindSet then begin
            repeat
                EmployeeDepandants.Rename(EmployeeDepandants."Line No.", Rec."No.");
            until EmployeeDepandants.Next = 0;
        end;

        EmployeeEmergencyContacts.Reset();
        EmployeeEmergencyContacts.SetRange("Employee No.", xRec."No.");
        if EmployeeEmergencyContacts.FindSet then begin
            repeat
                EmployeeEmergencyContacts.Rename(EmployeeEmergencyContacts."Line No", Rec."No.");
            until EmployeeEmergencyContacts.Next = 0;
        end;

        EmployeeProffesionalBodies.Reset();
        EmployeeProffesionalBodies.SetRange("Employee No.", xRec."No.");
        if EmployeeProffesionalBodies.FindSet then begin
            repeat
                EmployeeProffesionalBodies.Rename(Rec."No.", EmployeeProffesionalBodies."Line No.");
            until EmployeeProffesionalBodies.Next = 0;
        end;

        EmployeeQualification.Reset();
        EmployeeQualification.SetRange("Employee No.", xRec."No.");
        if EmployeeQualification.FindSet then begin
            repeat
                EmployeeQualification.Rename(Rec."No.", EmployeeQualification."Line No.");
            until EmployeeQualification.Next = 0;
        end;

        EmployeeRelative.Reset();
        EmployeeRelative.SetRange("Employee No.", xRec."No.");
        if EmployeeRelative.FindSet then begin
            repeat
                EmployeeRelative.Rename(Rec."No.", EmployeeRelative."Line No.");
            until EmployeeRelative.Next = 0;
        end;

        EmployeeWorkHistory.Reset();
        EmployeeWorkHistory.SetRange("Employee No.", xRec."No.");
        if EmployeeWorkHistory.FindSet then begin
            repeat
                EmployeeWorkHistory.Rename(Rec."No.", EmployeeWorkHistory."Line No.");
            until EmployeeWorkHistory.Next = 0;
        end;
    end;

    var
        HumanResSetup: Record "Human Resources Setup";
        Res: Record Resource;
        PostCode: Record "Post Code";
        AlternativeAddr: Record "Alternative Address";
        EmployeeQualification: Record "Employee Qualification";
        Relative: Record "Employee Relative";
        EmployeeAbsence: Record "Employee Absence";
        MiscArticleInformation: Record "Misc. Article Information";
        ConfidentialInformation: Record "Confidential Information";
        HumanResComment: Record "Human Resource Comment Line";
        SalespersonPurchaser: Record "Salesperson/Purchaser";
        NoSeriesMgt: Codeunit "No. Series";
        EmployeeResUpdate: Codeunit "Employee/Resource Update";
        EmployeeSalespersonUpdate: Codeunit "Employee/Salesperson Update";
        DimMgt: Codeunit DimensionManagement;
        Text000: Label 'Before you can use Online Map, you must fill in the Online Map Setup window.\See Setting Up Online Map in Help.';
        BlockedEmplForJnrlErr: Label 'You cannot create this document because employee %1 is blocked due to privacy.', Comment = '%1 = employee no.';
        BlockedEmplForJnrlPostingErr: Label 'You cannot post this document because employee %1 is blocked due to privacy.', Comment = '%1 = employee no.';
        EmployeeLinkedToResourceErr: Label 'You cannot link multiple employees to the same resource. Employee %1 is already linked to that resource.', Comment = '%1 = employee no.';
        HRDates: Codeunit "HR Dates";
        KeyLen: Integer;
        i: Integer;
        HasUpper: Boolean;
        HasLower: Boolean;
        HasNumeric: Boolean;
        EmployeePayrollScales: Record "Employee Payroll Scales";
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        PayrollSalaryCard: Record "Payroll Salary Card";
        IncomeDeductionConfiguration: Record "Income/Deduction Configuration";
        HRJobs: Record "HR Jobs";
        Dimension: Record Dimension;
        Employee: Record Employee;
        NoEmployees: Integer;
        DimensionValue: Record "Dimension Value";
        SalaryScalePointers: Record "Salary Scale Pointers";
        KenyaBankCodes: Record "Kenya Bank Codes";
        KenyaBankBranches: Record "Kenya Bank Branches";
        UserSetup: Record "User Setup";
        GrantApprovers: Record "Grant Approvers";
        ProbationDurationText: Text;
        AppraisalHeader: Record "Appraisal Header";
        TrainingApplication: Record "Training Application";
        OrganisationManagement: Codeunit "Organisation Management";

    /*//[Scope('Personalization')]
    procedure AssistEdit(): Boolean
    begin
        HumanResSetup.Get;
        HumanResSetup.TestField("Employee Nos.");
        if NoSeriesMgt.SelectSeries(HumanResSetup."Employee Nos.", xRec."No. Series", "No. Series") then begin
            NoSeriesMgt.SetSeries("No.");
            exit(true);
        end;
    end;

    //[Scope('Personalization')]
    procedure FullName(): Text[100]
    var
        NewFullName: Text[100];
        Handled: Boolean;
    begin
        OnBeforeGetFullName(Rec, NewFullName, Handled);
        if Handled then
            exit(NewFullName);

        if "Middle Name" = '' then
            exit("First Name" + ' ' + "Last Name");

        exit("First Name" + ' ' + "Middle Name" + ' ' + "Last Name");
    end;

    //[Scope('Personalization')]
    procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        DimMgt.ValidateDimValueCode(FieldNumber, ShortcutDimCode);
        DimMgt.SaveDefaultDim(DATABASE::Employee, "No.", FieldNumber, ShortcutDimCode);
        Modify;
    end;

    //[Scope('Personalization')]
    procedure DisplayMap()
    var
        MapPoint: Record "Online Map Setup";
        MapMgt: Codeunit "Online Map Management";
    begin
        if MapPoint.FindFirst() then
            MapMgt.MakeSelection(DATABASE::Employee, GetPosition)
        else
            Message(Text000);
    end;*/

    local procedure UpdateSearchName()
    var
        PrevSearchName: Code[250];
    begin
        PrevSearchName := xRec.FullName + ' ' + xRec.Initials;
        if ((("First Name" <> xRec."First Name") or ("Middle Name" <> xRec."Middle Name") or ("Last Name" <> xRec."Last Name") or
             (Initials <> xRec.Initials)) and ("Search Name" = PrevSearchName))
        then
            "Search Name" := SetSearchNameToFullnameAndInitials;
    end;

    local procedure SetSearchNameToFullnameAndInitials(): Code[250]
    begin
        exit(FullName);
    end;

    /* //[Scope('Personalization')]
     procedure GetBankAccountNo(): Text
     begin
         if IBAN <> '' then
             exit(DelChr(IBAN, '=<>'));

         if "Bank Account No." <> '' then
             exit("Bank Account No.");
     end;

     //[Scope('Personalization')]
     procedure CheckBlockedEmployeeOnJnls(IsPosting: Boolean)
     begin
         if "Privacy Blocked" then begin
             if IsPosting then
                 Error(BlockedEmplForJnrlPostingErr, "No.");
             Error(BlockedEmplForJnrlErr, "No.")
         end;
     end;

     [IntegrationEvent(false, false)]
     local procedure OnBeforeGetFullName(Employee: Record Employee; var NewFullName: Text[100]; var Handled: Boolean)
     begin
     end;*/


    local procedure CheckIfAnEmployeeIsLinkedToTheResource(ResourceNo: Code[20])
    var
        Employee: Record Employee;
    begin
        Employee.SetFilter("No.", '<>%1', "No.");
        Employee.SetRange("Resource No.", ResourceNo);
        if Employee.FindFirst() then
            Error(EmployeeLinkedToResourceErr, Employee."No.");
    end;

    local procedure fn_FullName()
    begin
        "Full Name" := "First Name" + ' ' + "Middle Name" + ' ' + "Last Name";
    end;

    Procedure GetEmployeeAge(): Text
    var
        HRDates: Codeunit "HR Dates";
    begin
        exit(HRDates.DetermineAge("Birth Date", Today));
    end;

    Procedure GetServicePeriod(): Text
    var
        HRDates: Codeunit "HR Dates";
    begin
        if Rec."Employment Date" <> 0D then
            exit(HRDates.DetermineAge(Rec."Employment Date", Today));
    end;

    Procedure GetPeriodToRetirement(): Text
    var
        HRDates: Codeunit "HR Dates";
    begin
        exit(HRDates.DetermineAge(Today, CalcDate(HumanResSetup."Retirement Age", Rec."Birth Date")));
    end;
}

