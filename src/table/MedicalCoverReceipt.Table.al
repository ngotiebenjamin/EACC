table 52203627 "Medical Cover Receipt"
{
    DrillDownPageID = "Leave Application List";
    LookupPageID = "Leave Application List";

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            Editable = false;
            NotBlank = false;
            TableRelation = Employee;

            trigger OnValidate()
            begin

                if Employee.Get("Employee No") then begin
                    Employee.TestField(Status, Employee.Status::Active);
                    HumanResourcesSetup.Get;
                    if CalcDate(HumanResourcesSetup."Retirement Age", Employee."Birth Date") < Today then
                        Error('You are beyond %1', HumanResourcesSetup."Retirement Age");
                    "Employee Name" := Format(Employee.Title) + Employee.FullName;
                    "Contact Address" := Employee.Address;
                    "Employee Phone No." := Employee."Mobile Phone No.";
                    "Global Dimension 1 Code" := Employee."Global Dimension 1 Code";
                    Validate("Global Dimension 1 Code");
                    Validate("Supervisor Code", Employee."Manager No.");
                    "Global Dimension 2 Code" := Employee."Global Dimension 2 Code";
                    "Phone No." := Employee."Phone No.";
                    "E-Mail Address" := Employee."E-Mail";
                    Validate("Cover Type");
                end;
            end;
        }
        field(2; "Application No"; Code[30])
        {
            Editable = false;
            NotBlank = false;
        }
        field(12; "Medical Status"; Option)
        {
            Editable = true;
            OptionCaption = 'Open,Submitted,Approved,Rejected,Canceled';
            OptionMembers = Open,Submitted,Approved,Rejected,Canceled;
        }
        field(15; Comments; Text[250])
        {
        }
        field(23; "No. series"; Code[10])
        {
        }
        field(26; "Employee Name"; Text[70])
        {
            Editable = false;
            TableRelation = Employee;
        }
        field(42; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(44; "Hospital Name"; Text[50])
        {
        }
        field(45; "Doctor's Name"; Text[50])
        {
        }
        field(46; Attachment; Boolean)
        {
            Editable = false;
        }
        field(47; "Supervisor Code"; Code[100])
        {
            Editable = false;

            trigger OnValidate()
            begin
                //TBL LM 1.0 VKP 26/08/2016 START
                if UserSetup.Get("Supervisor Code") then begin

                    if Employee.Get(UserSetup."Employee No.") then
                        "Supervisor Name" := Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name";
                    //TBL LM 1.0 VKP 26/08/2016 END
                end;
            end;
        }
        field(48; "Supervisor Name"; Text[70])
        {
            Editable = false;
        }
        field(49; "Receipt Amount"; Decimal)
        {
            Editable = true;

            trigger OnValidate()
            begin
                if "Receipt Amount" >= "Balance Before" then begin
                    Message('You are about to exceed your limit of', "Balance Before");
                    "Exceed Balance" := true
                end else
                    "Exceed Balance" := false;
                "Balance After" := "Balance Before" - "Receipt Amount";
            end;
        }
        field(50; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(53; Status; Option)
        {
            Editable = true;
            OptionCaption = 'New,Pending Approval,Approved,Rejected';
            OptionMembers = New,"Pending Approval",Approved,Rejected;
        }
        field(57; "Cover Type"; Code[20])
        {
            DataClassification = CustomerContent;
            InitValue = 'OUTPATIENT';
            TableRelation = "Medical Cover Types".Code;

            trigger OnValidate()
            begin
                if MedicalCoverTypes.Get("Cover Type") then begin
                    "Limit Amount" := MedicalCoverTypes."Annual Amount";
                end;
                //GeneralSetup.GET;
                LeaveCalendar.Reset();
                LeaveCalendar.SetRange("Current Leave Calendar", true);
                if LeaveCalendar.FindFirst() then begin
                    LeaveEntries.Reset();
                    LeaveEntries.SetRange("Employee No.", "Employee No");
                    LeaveEntries.SetRange("Cover Type", "Cover Type");
                    LeaveEntries.SetRange("Medical Entry Type", LeaveEntries."Medical Entry Type"::OpeinigBalance);
                    LeaveEntries.SetRange(Closed, false);
                    if LeaveEntries.FindSet then begin
                        LeaveEntries.CalcSums(Amount);
                        "Limit Amount" := LeaveEntries.Amount;
                    end;

                    LeaveEntries.Reset();
                    LeaveEntries.SetRange("Employee No.", "Employee No");
                    LeaveEntries.SetRange("Cover Type", "Cover Type");
                    LeaveEntries.SetRange("Medical Entry Type", LeaveEntries."Medical Entry Type"::Negative);
                    LeaveEntries.SetRange(Closed, false);
                    if LeaveEntries.FindSet then begin
                        LeaveEntries.CalcSums(Amount);
                        "Used Amount" := Abs(LeaveEntries.Amount);
                    end;
                end;/* else
                    Erase('There is No medical calender Period Set Up');*/
                "Balance Before" := "Limit Amount" - "Used Amount";
            end;
        }
        field(59; "Start Date"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                TempDate: Date;
            begin
            end;
        }
        field(60; "End Date"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                TempDate: Date;
            begin
            end;
        }
        field(70; "Application Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(73; "User ID"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(77; "Limit Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(78; "Used Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(79; "Balance Before"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;

            trigger OnValidate()
            var
                IntDays: Integer;
                NewDate: Date;
                HDays: Integer;
                TotDays: Integer;
                i: Integer;
            begin
            end;
        }
        field(80; "Balance After"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(81; "Return Date"; Date)
        {
            Editable = false;
        }
        field(82; "Reporting Date"; Date)
        {
            Editable = false;
        }
        field(83; "Created By"; Code[70])
        {
            TableRelation = "User Setup";
        }
        field(84; "Created On"; Date)
        {
        }
        field(85; "Contact Address"; Text[100])
        {
        }
        field(86; "Employee Phone No."; Code[20])
        {
        }
        field(87; "Medical Calender Code"; Code[40])
        {
        }
        field(88; Posted; Boolean)
        {
        }
        field(89; "Approval Entries"; Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE("Document No." = FIELD("Application No")));
            FieldClass = FlowField;
        }
        field(90; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(94; "Phone No."; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(95; "E-Mail Address"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(98; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(99; "Receipt No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(100; "Exceed Balance"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(101; "Drugs Issued"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(102; "Drugs Amount"; Decimal)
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
        //TESTFIELD(Status,Status::New);
    end;

    trigger OnInsert()
    begin

        MedicalCoverSetup.Get;
        MedicalCoverSetup.TestField("Leave Application Nos.");
        if "Application No" = '' then begin
            "Application No" := NoSeriesManagement.GetNextNo(MedicalCoverSetup."Leave Application Nos.", Today, true);
        end;

        "Application Date" := Today;
        UserSetup.Get(UserId);
        UserSetup.TestField("Employee No.");
        "Employee No" := UserSetup."Employee No.";
        Validate("Employee No");
        "User ID" := UserId;
        "Created By" := UserId;
        "Created On" := Today;
        Validate("Cover Type");
        LeaveCalendar.Reset();
        LeaveCalendar.SetRange("Current Leave Calendar", true);
        if LeaveCalendar.FindFirst() then begin
            "Medical Calender Code" := LeaveCalendar."Calendar Code";
            "Start Date" := LeaveCalendar."Start Date";
            "End Date" := LeaveCalendar."End Date";
        end else
            Error('No current calender was found');
    end;

    trigger OnModify()
    begin
        //TESTFIELD("Approval Status","Approval Status"::New);
    end;

    trigger OnRename()
    begin
        Error(Text000, TableCaption);
    end;

    var
        HumanResourcesSetup: Record "Human Resources Setup";
        UserSetup: Record "User Setup";
        Employee: Record Employee;
        LeaveTypes: Record "Medical Cover Types";
        gCduNoSeriesMgt: Codeunit "No. Series";
        gCduCalendarMgt: Codeunit "Calendar Management";
        CompanyInformation: Record "Company Information";
        gDateNextWorkingDate: Date;
        gTxtDescription: Text;
        BaseCalendarChange: Record "Base Calendar Change";
        Date: Record Date;
        Text000: Label 'You cannot rename  %1';
        LeaveSetup: Record "Medical Cover Setup";
        NoSeriesManagement: Codeunit "No. Series";
        CalendarManagement: Codeunit "Calendar Management";
        LeaveEntries: Record "Medical Ledger Entries";
        EmployeeLeaveApplication: Record "leave Application";
        Balance: Decimal;
        Weekends: Integer;
        Holidays: Integer;
        GeneralSetup: Record "HR Setup";
        AccountingPeriod: Record "Accounting Period";
        EmployeeLeave: Record "Medical Cover Receipt";
        LeaveCalendar: Record "Medical Calendar";
        leaveApplication: Record "Medical Cover Receipt";
        IanSoftFactory: Codeunit IanSoftFactory;
        LeavePlanLines: Record "Leave Plan Lines";
        LeavePlan: Record "Leave Plan";
        NoDays: DateFormula;
        NoDaysString: Text;
        DimensionValue: Record "Dimension Value";
        MinNoEmployee: Integer;
        LeaveTypesCopy: Record "Medical Cover Types";
        TheDayToday: Date;
        TheNextDay: Date;
        EndDate: Date;
        NoWeekendDays: Integer;
        NonWorkingDaysDates: Record "Non Working Days & Dates";
        DaysCounted: Integer;
        MedicalCoverSetup: Record "Medical Cover Setup";
        MedicalCoverReceipt: Record "Medical Cover Receipt";
        MedicalCoverTypes: Record "Medical Cover Types";
}

