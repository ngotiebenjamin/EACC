table 52203580 "Job Applications"
{
    Caption = 'Job Applicant Profile';
    DataCaptionFields = "No.", "First Name", "Middle Name", "Last Name";
    DrillDownPageID = "Employee List";
    LookupPageID = "Employee List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    HumanResSetup.Get;
                    NoSeriesMgt.TestManual(HumanResSetup."Employee Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "First Name"; Text[30])
        {
            Caption = 'First Name';

            trigger OnValidate()
            begin
                fn_FullName;
            end;
        }
        field(3; "Middle Name"; Text[30])
        {
            Caption = 'Middle Name';

            trigger OnValidate()
            begin
                fn_FullName
            end;
        }
        field(4; "Last Name"; Text[30])
        {
            Caption = 'Last Name';

            trigger OnValidate()
            begin
                fn_FullName;
            end;
        }
        field(5; Initials; Text[30])
        {
            Caption = 'Initials';

            trigger OnValidate()
            begin
                if ("Search Name" = UpperCase(xRec.Initials)) or ("Search Name" = '') then
                    "Search Name" := Initials;
            end;
        }
        field(6; "Job Title"; Text[30])
        {
            Caption = 'Job Title';

            trigger OnValidate()
            begin
                if HRJobs.Get("Job Title") then
                    "Job Description" := HRJobs."Job Description";
            end;
        }
        field(7; "Search Name"; Code[250])
        {
            Caption = 'Search Name';

            trigger OnValidate()
            begin
                if "Search Name" = '' then
                    "Search Name" := SetSearchNameToFullnameAndInitials;
            end;
        }
        field(8; Address; Text[100])
        {
            Caption = 'Address';
        }
        field(9; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
        }
        field(10; City; Text[30])
        {
            Caption = 'City';
            TableRelation = IF ("Country/Region Code" = CONST('')) "Post Code".City
            ELSE IF ("Country/Region Code" = FILTER(<> '')) "Post Code".City WHERE("Country/Region Code" = FIELD("Country/Region Code"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnLookup()
            begin
                PostCode.LookupPostCode(City, "Post Code", County, "Country/Region Code");
            end;

            trigger OnValidate()
            begin
                PostCode.ValidateCity(City, "Post Code", County, "Country/Region Code", (CurrFieldNo <> 0) and GuiAllowed);
            end;
        }
        field(11; "Post Code"; Code[20])
        {
            Caption = 'Post Code';
            TableRelation = IF ("Country/Region Code" = CONST('')) "Post Code"
            ELSE IF ("Country/Region Code" = FILTER(<> '')) "Post Code" WHERE("Country/Region Code" = FIELD("Country/Region Code"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnLookup()
            begin
                PostCode.LookupPostCode(City, "Post Code", County, "Country/Region Code");
            end;

            trigger OnValidate()
            begin
                PostCode.ValidatePostCode(City, "Post Code", County, "Country/Region Code", (CurrFieldNo <> 0) and GuiAllowed);
            end;
        }
        field(12; County; Text[30])
        {
            CaptionClass = '5,1,' + "Country/Region Code";
            Caption = 'County';
        }
        field(13; "Phone No."; Text[30])
        {
            Caption = 'Phone No.';
            ExtendedDatatype = PhoneNo;
        }
        field(14; "Mobile Phone No."; Text[30])
        {
            Caption = 'Mobile Phone No.';
            ExtendedDatatype = PhoneNo;
        }
        field(15; "E-Mail"; Text[80])
        {
            Caption = 'Email';
            ExtendedDatatype = EMail;

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                MailManagement.ValidateEmailAddressField("E-Mail");
            end;
        }
        field(16; "Alt. Address Code"; Code[10])
        {
            Caption = 'Alt. Address Code';
            TableRelation = "Alternative Address".Code WHERE("Employee No." = FIELD("No."));
        }
        field(17; "Alt. Address Start Date"; Date)
        {
            Caption = 'Alt. Address Start Date';
        }
        field(18; "Alt. Address End Date"; Date)
        {
            Caption = 'Alt. Address End Date';
        }
        field(19; Picture; BLOB)
        {
            Caption = 'Picture';
            ObsoleteReason = 'Replaced by Image field';
            ObsoleteState = Pending;
            SubType = Bitmap;
        }
        field(20; "Birth Date"; Date)
        {
            Caption = 'Birth Date';
        }
        field(21; "Social Security No."; Text[30])
        {
            Caption = 'Social Security No.';
        }
        field(22; "Union Code"; Code[10])
        {
            Caption = 'Union Code';
            TableRelation = Union;
        }
        field(23; "Union Membership No."; Text[30])
        {
            Caption = 'Union Membership No.';
        }
        field(24; Gender; Option)
        {
            Caption = 'Gender';
            OptionCaption = ' ,Female,Male';
            OptionMembers = " ",Female,Male;
        }
        field(25; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";

            trigger OnValidate()
            begin
                PostCode.CheckClearPostCodeCityCounty(City, "Post Code", County, "Country/Region Code", xRec."Country/Region Code");
            end;
        }
        field(26; "Manager No."; Code[20])
        {
            Caption = 'Manager No.';
            TableRelation = Employee;
        }
        field(27; "Emplymt. Contract Code"; Code[10])
        {
            Caption = 'Emplymt. Contract Code';
            TableRelation = "Employment Contract";
        }
        field(28; "Statistics Group Code"; Code[10])
        {
            Caption = 'Statistics Group Code';
            TableRelation = "Employee Statistics Group";
        }
        field(29; "Employment Date"; Date)
        {
            Caption = 'Employment Date';
        }
        field(31; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Active,Inactive,Terminated,OnLeave,New,Pending Approval';
            OptionMembers = Active,Inactive,Terminated,OnLeave,New,"Pending Approval";

            trigger OnValidate()
            begin
                EmployeeQualification.SetRange("Employee No.", "No.");
                EmployeeQualification.ModifyAll("Employee Status", Status);
                Modify;
            end;
        }
        field(32; "Inactive Date"; Date)
        {
            Caption = 'Inactive Date';
        }
        field(33; "Cause of Inactivity Code"; Code[10])
        {
            Caption = 'Cause of Inactivity Code';
            TableRelation = "Cause of Inactivity";
        }
        field(34; "Termination Date"; Date)
        {
            Caption = 'Termination Date';
        }
        field(35; "Grounds for Term. Code"; Code[10])
        {
            Caption = 'Grounds for Term. Code';
            TableRelation = "Grounds for Termination";
        }
        field(36; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1, "Global Dimension 1 Code");
            end;
        }
        field(37; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2, "Global Dimension 2 Code");
            end;
        }
        field(38; "Resource No."; Code[20])
        {
            Caption = 'Resource No.';
            TableRelation = Resource WHERE(Type = CONST(Person));

            trigger OnValidate()
            begin
                // IF ("Resource No." <> '') AND Res.WRITEPERMISSION THEN BEGIN
                //  CheckIfAnEmployeeIsLinkedToTheResource("Resource No.");
                //  EmployeeResUpdate.ResUpdate(Rec);
                // END;
            end;
        }
        field(39; Comment; Boolean)
        {
            CalcFormula = Exist("Human Resource Comment Line" WHERE("Table Name" = CONST(Employee),
                                                                     "No." = FIELD("No.")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(40; "Last Date Modified"; Date)
        {
            Caption = 'Last Date Modified';
            Editable = false;
        }
        field(41; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(42; "Global Dimension 1 Filter"; Code[20])
        {
            CaptionClass = '1,3,1';
            Caption = 'Global Dimension 1 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(43; "Global Dimension 2 Filter"; Code[20])
        {
            CaptionClass = '1,3,2';
            Caption = 'Global Dimension 2 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(44; "Cause of Absence Filter"; Code[10])
        {
            Caption = 'Cause of Absence Filter';
            FieldClass = FlowFilter;
            TableRelation = "Cause of Absence";
        }
        field(45; "Total Absence (Base)"; Decimal)
        {
            CalcFormula = Sum("Employee Absence"."Quantity (Base)" WHERE("Employee No." = FIELD("No."),
                                                                          "Cause of Absence Code" = FIELD("Cause of Absence Filter"),
                                                                          "From Date" = FIELD("Date Filter")));
            Caption = 'Total Absence (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(46; Extension; Text[30])
        {
            Caption = 'Extension';
        }
        field(47; "Employee No. Filter"; Code[20])
        {
            Caption = 'Employee No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Employee;
        }
        field(48; Pager; Text[30])
        {
            Caption = 'Pager';
        }
        field(49; "Fax No."; Text[30])
        {
            Caption = 'Fax No.';
        }
        field(50; "Company E-Mail"; Text[80])
        {
            Caption = 'Company Email';
            ExtendedDatatype = EMail;

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                MailManagement.ValidateEmailAddressField("Company E-Mail");
            end;
        }
        field(51; Title; Text[30])
        {
            Caption = 'Title';
        }
        field(52; "Salespers./Purch. Code"; Code[20])
        {
            Caption = 'Salespers./Purch. Code';
            TableRelation = "Salesperson/Purchaser";
        }
        field(53; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(54; "Last Modified Date Time"; DateTime)
        {
            Caption = 'Last Modified Date Time';
            Editable = false;
        }
        field(55; "Employee Posting Group"; Code[20])
        {
            Caption = 'Employee Posting Group';
            TableRelation = "Employee Posting Group";
        }
        field(56; "Bank Branch No."; Text[20])
        {
            Caption = 'Bank Branch No.';
        }
        field(57; "Bank Account No."; Text[30])
        {
            Caption = 'Bank Account No.';
        }
        field(58; IBAN; Code[50])
        {
            Caption = 'IBAN';

            trigger OnValidate()
            var
                CompanyInfo: Record "Company Information";
            begin
                CompanyInfo.CheckIBAN(IBAN);
            end;
        }
        field(59; Balance; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = - Sum("Detailed Employee Ledger Entry".Amount WHERE("Employee No." = FIELD("No."),
                                                                              "Initial Entry Global Dim. 1" = FIELD("Global Dimension 1 Filter"),
                                                                              "Initial Entry Global Dim. 2" = FIELD("Global Dimension 2 Filter"),
                                                                              "Posting Date" = FIELD("Date Filter")));
            Caption = 'Balance';
            Editable = false;
            FieldClass = FlowField;
        }
        field(60; "SWIFT Code"; Code[20])
        {
            Caption = 'SWIFT Code';
            TableRelation = "SWIFT Code";
            ValidateTableRelation = false;
        }
        field(80; "Application Method"; Option)
        {
            Caption = 'Application Method';
            OptionCaption = 'Manual,Apply to Oldest';
            OptionMembers = Manual,"Apply to Oldest";
        }
        field(140; Image; Media)
        {
            Caption = 'Image';
            ExtendedDatatype = Person;
        }
        field(150; "Privacy Blocked"; Boolean)
        {
            Caption = 'Privacy Blocked';
        }
        field(1100; "Cost Center Code"; Code[20])
        {
            Caption = 'Cost Center Code';
            TableRelation = "Cost Center";
        }
        field(1101; "Cost Object Code"; Code[20])
        {
            Caption = 'Cost Object Code';
            TableRelation = "Cost Object";
        }
        field(8000; Id; Guid)
        {
            Caption = 'Id';
        }
        field(70000; "Full Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(70001; "National ID"; Code[10])
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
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
            end;
        }
        field(70002; Age; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(70003; "Physical Address"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(70004; Grade; Code[10])
        {
            DataClassification = CustomerContent;
            TableRelation = "Employee Payroll Scales".Scale;

            trigger OnValidate()
            begin
                if (Rec.Grade <> xRec.Grade) and (xRec.Grade <> '') then begin
                    if not Confirm('You are about to change the grade of Employee ' + Format("No." + ':' + "Full Name") +
                                    '\ The consequences of doing this will be \' +
                                    '\ 1. Payroll Earnings and deductions only related to the previous grade will be replaced' +
                                     'with earnings and deductions of new grade' +
                                     '\ 2. Basic pay of the employee will be replaced with the basic pay linked to the new grade' +
                                     '\ Do you still wish to continue?') then begin
                        Grade := xRec.Grade;
                        Rec.Modify(true);
                        exit;
                    end;
                end;

                if (Rec.Grade = '') and (xRec.Grade <> '') then begin
                    if PayrollSalaryCard.Get("No.") then begin
                        PayrollSalaryCard."Basic Pay" := 0;
                        PayrollSalaryCard."Pays SHIF" := false;
                        PayrollSalaryCard."Pays NSSF" := false;
                        PayrollSalaryCard."Pays PAYE" := false;
                        PayrollSalaryCard.Modify(true);
                    end;

                    PayrollEmployeeTransaction.Reset();
                    PayrollEmployeeTransaction.SetRange("Employee Code", "No.");
                    if PayrollEmployeeTransaction.FindSet then
                        PayrollEmployeeTransaction.DeleteAll;
                end;

                if (Rec.Grade <> xRec.Grade) then begin
                    if PayrollSalaryCard.Get("No.") then begin
                        PayrollSalaryCard."Basic Pay" := 0;
                        PayrollSalaryCard."Pays SHIF" := false;
                        PayrollSalaryCard."Pays NSSF" := false;
                        PayrollSalaryCard."Pays PAYE" := false;
                        PayrollSalaryCard.Modify(true);
                    end;


                    IncomeDeductionConfiguration.Reset();
                    IncomeDeductionConfiguration.SetRange(Scale, Grade);
                    if IncomeDeductionConfiguration.FindSet then begin
                        repeat
                            PayrollEmployeeTransaction.Reset();
                            PayrollEmployeeTransaction.SetRange("Employee Code", "No.");
                            PayrollEmployeeTransaction.SetRange("Transaction Code", IncomeDeductionConfiguration."Transaction Code");
                            if PayrollEmployeeTransaction.Find('-') then
                                PayrollEmployeeTransaction.DeleteAll;
                        until IncomeDeductionConfiguration.Next = 0;
                    end;

                end;


                if EmployeePayrollScales.Get(Grade) then begin
                    if PayrollSalaryCard.Get("No.") then begin
                        PayrollSalaryCard."Basic Pay" := EmployeePayrollScales."Leave Allowance Amount";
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
                        PayrollSalaryCard."Basic Pay" := EmployeePayrollScales."Leave Allowance Amount";
                        PayrollSalaryCard.Insert(true);
                    end;
                    IncomeDeductionConfiguration.Reset();
                    IncomeDeductionConfiguration.SetRange(Scale, Grade);
                    if IncomeDeductionConfiguration.FindSet then begin
                        repeat
                            PayrollEmployeeTransaction.Init;
                            PayrollEmployeeTransaction."Employee Code" := "No.";
                            PayrollEmployeeTransaction.Validate("Employee Code");
                            PayrollEmployeeTransaction."Transaction Code" := IncomeDeductionConfiguration."Transaction Code";
                            PayrollEmployeeTransaction.Validate("Transaction Code");
                            PayrollEmployeeTransaction.Validate(Amount, IncomeDeductionConfiguration.Amount);
                            PayrollEmployeeTransaction.Insert(true);
                        until IncomeDeductionConfiguration.Next = 0;
                    end;
                end;
            end;
        }
        field(70005; "Nature Of Employment"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Contract,Permanent,Board,Secondary';
            OptionMembers = " ",Contract,Permanent,Board,Secondary;
        }
        field(70006; "Global Dimension 1 Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(70007; "SHIF Number"; Code[15])
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "SHIF Number" = '' then
                    exit;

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
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "NSSF Number" = '' then
                    exit;

                "NSSF Number" := UpperCase("NSSF Number");

                HasLower := false;
                HasUpper := false;
                HasNumeric := false;

                KeyLen := StrLen("NSSF Number");

                for i := 1 to StrLen("NSSF Number") do begin
                    case "NSSF Number"[i] of
                        'A' .. 'Z':
                            HasUpper := true;
                        'a' .. 'z':
                            HasLower := true;
                        '0' .. '9':
                            HasNumeric := true;
                    end;
                end;

                if (HasUpper) or (HasLower) then
                    Error('NSSF No. Must be numeric');
            end;
        }
        field(70009; "KRA Number"; Code[15])
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "KRA Number" = '' then
                    exit;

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
            end;
        }
        field(70010; "Marital Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Single,Married,Separated,Divorced,Widow(er),Other';
            OptionMembers = " ",Single,Married,Separated,Divorced,"Widow(er)",Other;
        }
        field(70011; "Suspend Leave Application"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70012; "Suspend Pay"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70013; "Date of Leaving"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(70014; Disabled; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70015; "Describe Disability"; Text[250])
        {
            DataClassification = CustomerContent;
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
        field(70019; "Balance (LCY)"; Decimal)
        {
            CalcFormula = Sum("Detailed Employee Ledger Entry"."Amount (LCY)" WHERE("Employee No." = FIELD("No."),
                                                                                     "Initial Entry Global Dim. 1" = FIELD("Global Dimension 1 Filter"),
                                                                                     "Initial Entry Global Dim. 2" = FIELD("Global Dimension 2 Filter"),
                                                                                     "Posting Date" = FIELD("Date Filter")));
            FieldClass = FlowField;
        }
        field(70020; "End of Probation Period"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(70021; "End of Contract Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(70022; "Annual Leave Balance"; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('ANNUAL'),
                                                                     Closed = CONST(false)));
            FieldClass = FlowField;
        }
        field(70023; "Martenity Leave Balance"; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('MAT'),
                                                                     Closed = CONST(false)));
            FieldClass = FlowField;
        }
        field(70024; "Study Leave Balance"; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('EXAM'),
                                                                     Closed = CONST(false)));
            FieldClass = FlowField;
        }
        field(70025; "Partenity Leave Balance"; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('PAT'),
                                                                     Closed = CONST(false)));
            FieldClass = FlowField;
        }
        field(70026; "Compasionate Leave Balance"; Decimal)
        {
            CalcFormula = Sum("Leave Ledger Entries".Quantity WHERE("Employee No." = FIELD("No."),
                                                                     "Posting Date" = FIELD("Date Filter"),
                                                                     "Leave Type" = CONST('COMPASSIONATE'),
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
                                                                     "Leave Type" = CONST('ANNUAL'),
                                                                     Closed = CONST(false)));
            FieldClass = FlowField;
        }
        field(70030; "Max Imprest Amount"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(70031; "Global Dimension 3 Code"; Code[50])
        {
            CaptionClass = '1,1,3';
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3),
                                                          Blocked = CONST(false));
        }
        field(70032; "Period To Retirement"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(70033; "Job Description"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(70034; "Service Period"; Text[40])
        {
            DataClassification = CustomerContent;
        }
        field(70035; "Payroll Scale"; Code[10])
        {
            DataClassification = CustomerContent;
            TableRelation = "Employee Payroll Scales".Scale;
        }
        field(70036; "Notice Period"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(70037; "Maximum Applicable Trainings"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(70038; "FOSA Account No"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(70039; "Reason For Pay Suspension"; Text[200])
        {
            DataClassification = CustomerContent;
        }
        field(70040; "Percentage To Hold"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(70041; "Probabtion Extended By"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(70042; "New Probation Period End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(70043; "Reasons For Extension"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(70044; "Bosa Account No"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(70045; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = CustomerContent;
            TableRelation = User."User Name";

            trigger OnLookup()
            var
                UserMgt: Codeunit "User Management";
            begin
            end;

            trigger OnValidate()
            var
                UserMgt: Codeunit "User Management";
            begin
            end;
        }
        field(70046; "Probation Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,On Probation,Terminated,Confirmed,Extended';
            OptionMembers = " ","On Probation",Terminated,Confirmed,Extended;
        }
        field(70047; "Probation Period Extended"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70048; "Payroll Number"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(70049; "Board Member"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70057; "Job Application status"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Application,Long Listed,Shortlisted,Interview,Offer Letter,Regret Letter,Employed,Unsuccessful,Submited';
            OptionMembers = Application,"Long Listed",Shortlisted,Interview,"Offer Letter","Regret Letter",Employed,Unsuccessful,Submited;
        }
        field(70058; "Requisition No"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "Job Requisition"."Requisition No";
            trigger OnValidate()
            var
            JobApplicationManagement: Codeunit "Job Application Management";
            JobRequisition: Record "Job Requisition";
            begin
                JobRequisition.Reset();
                JobRequisition.SetRange("Requisition No", "Requisition No");
                if JobRequisition.FindFirst() then begin
                    Rec."Reference No" := JobRequisition."Reference No";
                    Rec."Job Applying For" := JobRequisition."Job Description";
                end;
                JobApplicationManagement.ValidateApplicationNo(Rec);
                JobApplicationManagement.InitsychometricQuestions(Rec);

            end;
        }
        field(70059; "Profile No"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "Job Applicant Profiles"."No.";
            trigger OnValidate()
            var
            IansoftFactory: Codeunit IanSoftFactory;
            JobManagement: Codeunit "Job Application Management";
            begin
                if not IansoftFactory.IanIsWebServiceUser(UserId) then
                if (Rec."Requisition No" <> '') and (Rec."Profile No" <> '') then
                JobManagement.IanValidateEmployeeRequirementEntries(Rec);

            end;
        }
        field(70060; "Cover Letter"; Text[250])
        {
            DataClassification = CustomerContent;
            ExtendedDatatype = URL;
        }
        field(70061; "Curriculum Vitae"; Text[250])
        {
            DataClassification = CustomerContent;
            ExtendedDatatype = URL;
        }
        field(70062; "Application Feedback"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(70063; "Job Applying For"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "HR Jobs";
        }
        field(90010; Score; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(90011; "Shortlist Entries"; Integer)
        {
            CalcFormula = Count("Shortlist Member Entries" WHERE("Applicant No" = FIELD("No.")));
            FieldClass = FlowField;
        }
        field(90012; "No of Shortlist"; Integer)
        {
            CalcFormula = Count("Shortlist Member Entries" WHERE("Applicant No" = FIELD("No."),
                                                                  Status = CONST(Shortlisted)));
            FieldClass = FlowField;
        }
        field(90013; "No Of Rejection"; Integer)
        {
            CalcFormula = Count("Shortlist Member Entries" WHERE("Applicant No" = FIELD("No."),
                                                                  Status = CONST(Rejected)));
            FieldClass = FlowField;
        }
        field(90014; Preference; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Interview Preference";
        }
        field(90015; "Offer Letter Accepted"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(90016; "Referee Response"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Positive,Negative,Conservative';
            OptionMembers = " ",Positive,Negative,Conservative;
        }
        field(90017; "Shortlist Preference"; Integer)
        {
            CalcFormula = Sum("Shortlist Member Entries".Sequence WHERE("Applicant No" = FIELD("No.")));
            FieldClass = FlowField;
        }
        field(90018; "Unsuccessful Reason"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(90019; "Accept Offer Letter"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
         field(90020;"Sub County";Text[30])
        {
            TableRelation = "Sub-Counties"."Sub-County" where(County = field(County));
        }
        field(90021;"Reference No";Text[50])
        {
    
        }
    }

    keys
    {
        key(Key1; "No.")
        {
        }
        key(Key2; "Search Name")
        {
        }
        key(Key3; Status, "Union Code")
        {
        }
        key(Key4; Status, "Emplymt. Contract Code")
        {
        }
        key(Key5; "Last Name", "First Name", "Middle Name")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", "First Name", "Last Name", Initials, "Job Title")
        {
        }
        fieldgroup(Brick; "Last Name", "First Name", "Job Title", Image)
        {
        }
    }

    trigger OnDelete()
    begin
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
    begin
        "Last Modified Date Time" := CurrentDateTime;
        if "No." = '' then begin
            HumanResSetup.Get;
            HumanResSetup.TestField("Job Application Nos");
            "No." := NoSeriesMgt.GetNextNo(HumanResSetup."Job Application Nos", Today, true);
        end;

        DimMgt.UpdateDefaultDim(
          DATABASE::Employee, "No.",
          "Global Dimension 1 Code", "Global Dimension 2 Code");
        UpdateSearchName;
    end;

    trigger OnModify()
    begin
        "Last Modified Date Time" := CurrentDateTime;
        "Last Date Modified" := Today;
        // IF Res.READPERMISSION THEN
        //  EmployeeResUpdate.HumanResToRes(xRec,Rec);
        // IF SalespersonPurchaser.READPERMISSION THEN
        //  EmployeeSalespersonUpdate.HumanResToSalesPerson(xRec,Rec);
        // UpdateSearchName;
    end;

    trigger OnRename()
    begin
        DimMgt.RenameDefaultDim(DATABASE::Employee, xRec."No.", "No.");
        "Last Modified Date Time" := CurrentDateTime;
        "Last Date Modified" := Today;
        UpdateSearchName;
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

    //[Scope('Personalization')]
    procedure AssistEdit(): Boolean
    begin
    end;

    //[Scope('Personalization')]
    procedure FullName(): Text[100]
    var
        NewFullName: Text[100];
        Handled: Boolean;
    begin
        //OnBeforeGetFullName(Rec,NewFullName,Handled);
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
    end;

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
        exit(FullName + ' ' + Initials);
    end;

    //[Scope('Personalization')]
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
    local procedure OnBeforeGetFullName(Employee: Record "Job Applications"; var NewFullName: Text[100]; var Handled: Boolean)
    begin
    end;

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

    //[Scope('Personalization')]
    procedure QualificationDetails() Details: Text
    var
        JobApplicantQualification: Record "Job Applicant Qualification";
        QualificationString: Integer;
    begin
        JobApplicantQualification.Reset();
        JobApplicantQualification.SetRange("Job Applicant No", Rec."Profile No");
        if JobApplicantQualification.FindFirst() then begin
            Details := '';
            repeat
                Details += JobApplicantQualification.Level + ' : ' + Format(JobApplicantQualification."Academic Qualification") + '& ';
                if Details <> '' then
                    Details := DelStr(Details, StrLen(Details) - 1, 1);
            until JobApplicantQualification.Next = 0;
        end else
            Details := 'No Qualifications Found'
    end;
}