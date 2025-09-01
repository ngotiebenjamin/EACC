table 52203602 "leave Application"

{
    DrillDownPageID = "Leave Application List";
    LookupPageID = "Leave Application List";

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            Editable = true;
            NotBlank = false;
            TableRelation = Employee;

            trigger OnValidate()
            var
                HrLeaveJournalManagement: Codeunit "HR Leave Jnl Management";
            begin

                if Employee.Get("Employee No") then begin
                    Employee.TestField(Status, Employee.Status::Active);
                    Employee.TestField("Suspend Leave Application", false);
                    HumanResourcesSetup.Get;
                    //    IF CALCDATE(HumanResourcesSetup."Retirement Age",Employee."Birth Date")<TODAY THEN
                    //      ERROR('You are beyond %1',HumanResourcesSetup."Retirement Age");
                    "Employee Name" := Format(Employee.Title) + ' ' + Employee.FullName;
                    "Contact Address" := Employee.Address;
                    "Employee Phone No." := Employee."Mobile Phone No.";
                    Validate("Global Dimension 1 Code", Employee."Global Dimension 1 Code");
                    Validate("Supervisor Code", Employee."Manager No.");
                    Validate("Global Dimension 2 Code", Employee."Global Dimension 2 Code");
                    "Phone No." := Employee."Phone No.";
                    Grade := Employee.Grade;
                    "E-Mail Address" := Employee."E-Mail";
                    Validate("Leave Code");
                end;

                UserSetup.Reset();
                UserSetup.SetRange("Employee No.", Rec."Employee No");
                if UserSetup.FindFirst() then
                    "User ID" := UserSetup."User ID";
                Rec."Reference No." := HrLeaveJournalManagement.GetNextLeaveApplicationNo(Rec."Application No", Rec."Leave Calender Code", Rec."Employee No");
                EmployeeLeaveApplication.Reset();
                EmployeeLeaveApplication.SetRange("Employee No", Rec."Employee No");
                EmployeeLeaveApplication.SetFilter(Status, '%1|%2', EmployeeLeaveApplication.Status::New, EmployeeLeaveApplication.Status::"Pending Approval");
                EmployeeLeaveApplication.SetRange("Leave Calender Code", Rec."Leave Calender Code");
                EmployeeLeaveApplication.SetRange("Nature of Application", EmployeeLeaveApplication."Nature of Application"::"Leave Appliction");
                EmployeeLeaveApplication.SetFilter("Application No", '<>%1', Rec."Application No");
                if EmployeeLeaveApplication.FindFirst() then
                    Error('You cannot create another leave application until leave No. %1 has been approved', EmployeeLeaveApplication."Application No");
            end;
        }
        field(2; "Application No"; Code[30])
        {
            Editable = false;
            NotBlank = false;
        }
        field(12; "Leave Status"; Option)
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
        field(26; "Employee Name"; Text[100])
        {
            //Editable = false;
            //TableRelation = Employee;
        }
        field(42; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));

            trigger OnValidate()
            begin
                DimensionValue.Reset();
                DimensionValue.SetRange(Code, "Global Dimension 1 Code");
                if DimensionValue.FindFirst() then begin
                    Employee.Reset();
                    Employee.SetRange("Global Dimension 1 Code", Rec."Global Dimension 1 Code");
                    Employee.SetRange(Status, Employee.Status::Active);
                end;
            end;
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
                if UserSetup.Get("Supervisor Code") then begin

                    if Employee.Get(UserSetup."Employee No.") then
                        "Supervisor Name" := Employee.FullName();
                end;
            end;
        }
        field(48; "Supervisor Name"; Text[70])
        {
            Editable = false;
        }
        field(49; "Total No. of Leaves Applied"; Decimal)
        {
            Editable = false;
            FieldClass = Normal;
        }
        field(50; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(51; Reliever; Code[100])
        {
            TableRelation = Employee where(Status = filter("Employee Status"::Active));
            trigger OnValidate()
            var
                HrLeaveJournalManagement: Codeunit "HR Leave Jnl Management";
            begin
                if Employee.Get(Reliever) then begin
                    if Employee."No." = Rec."Employee No" then
                        Error('You cannot relieve yourself');
                    "Reliever Name" := Employee.FullName();
                end;
                HrLeaveJournalManagement.CheckRelieverIsOnLeave(Rec);




            end;
        }
        field(52; "Reliever Name"; Text[100])
        {
            Editable = false;
        }
        field(53; Status; Option)
        {
            Editable = false;
            OptionCaption = 'New,Pending Approval,Approved,Rejected';
            OptionMembers = New,"Pending Approval",Approved,Rejected;
        }
        field(54; "Approval Level"; Integer)
        {
            Editable = false;
        }
        field(55; "Action Id"; Code[200])
        {
            Editable = false;
            TableRelation = "User Setup";
        }
        field(56; "Current Level"; Integer)
        {
            Editable = false;
        }
        field(57; "Leave Code"; Code[20])
        {

            //InitValue = 'AL';
            TableRelation = "Leave Types".Code;

            trigger OnValidate()
            begin
                "Leave balance" := 0;

                if (xRec."Leave Code" <> Rec."Leave Code") and (Rec."Leave Code" <> '') then begin
                    Validate("Start Date");
                    Days := 0;
                    "End Date" := 0D;
                    "Reporting Date" := 0D;
                    "Weekend Days" := 0;
                    Rec.Holidays := 0;
                    "Total No Of Days" := 0;
                    "Days Applied" := 0;
                end;

                if LeaveTypes.Get("Leave Code") then begin
                    "Leave Type Decription" := LeaveTypes.Description;
                    if Employee.Get("Employee No") then begin
                        if (LeaveTypes.Gender in [LeaveTypes.Gender::Female]) and (Employee.Gender in [Employee.Gender::Male]) then
                            Error('This Leave type is only applicable by %1', LeaveTypes.Gender);
                        if (LeaveTypes.Gender in [LeaveTypes.Gender::Male]) and (Employee.Gender in [Employee.Gender::Female]) then
                            Error('This Leave type is only applicable by %1', LeaveTypes.Gender);
                    end;
                end else
                    "Leave Type Decription" := '';

                if "Nature of Application" in ["Nature of Application"::"Leave Appliction"] then begin
                    //GeneralSetup.GET;
                    LeaveCalendar.Reset();
                    LeaveCalendar.SetRange("Current Leave Calendar", true);
                    if LeaveCalendar.FindFirst() then begin
                        LeaveEntries.Reset();
                        LeaveEntries.SetRange("Employee No.", Rec."Employee No");
                        LeaveEntries.SetRange("Leave Type", Rec."Leave Code");
                        LeaveEntries.SetRange(Closed, false);
                        if LeaveEntries.FindSet() then begin
                            //Message('Leave Type %1 & Leave Code %2', LeaveEntries."Leave Type", Rec."Leave Code");
                            LeaveEntries.CalcSums(Quantity);
                            Balance := LeaveEntries.Quantity;
                            "Leave balance" := Balance;
                        end;// ELSE MESSAGE(LeaveEntries.GETFILTERS);
                    end;/* else
                        Erase('There is No Leave Period Set Up');*/
                end;

                if "Nature of Application" in ["Nature of Application"::"Leave Reinstatement"] then begin
                    Validate("Calender of Interest");
                    "Days to Reinstatement" := 0;
                end;
            end;
        }
        field(58; "Days Applied"; Decimal)
        {
            Editable = true;
            trigger OnValidate()
            var
                ContractFound: Boolean;
                TheCurrentDate: Date;
                IsWeekend: Boolean;
                IsHoliday: Boolean;
                IntCount: Integer;
            begin
                LeaveTypes.GET("Leave Code");
                IF "Days Applied" > "Leave balance" THEN
                    ERROR('You Cannot Apply for more than %1 Days', "Leave balance");
                IF "Days Applied" < 0 THEN
                    "Days Applied" := 0;
                if Rec."Start Date" <> 0D then begin
                    Rec.Validate("Start Date");
                end;
                LeaveTypes.GET("Leave Code");
                IF NOT (LeaveTypes."Special Categorization" IN [LeaveTypes."Special Categorization"::Partenity,
                                                                LeaveTypes."Special Categorization"::Martenity,
                                                                LeaveTypes."Special Categorization"::Sick]) THEN BEGIN
                    IF Days > "Leave balance" THEN
                        ERROR('Days cannot exceed your leave balance of %1', "Leave balance");
                    "Balance After" := "Leave balance" - Days;
                END ELSE
                    IF "Days Applied" > LeaveTypes.Days THEN
                        ERROR('Maximum applicable days are %1', LeaveTypes.Days);


                IF NOT (LeaveTypes."Special Categorization" IN [LeaveTypes."Special Categorization"::Partenity,
                                                                LeaveTypes."Special Categorization"::Martenity,
                                                                LeaveTypes."Special Categorization"::Sick]) THEN BEGIN
                    "Balance After" := 0;
                END;

                VALIDATE("Balance After");


            end;
        }
        field(59; "Start Date"; Date)
        {
            trigger OnValidate()
            var
                TempDate: Date;
                HrLeaveJournalManagement: Codeunit "HR Leave Jnl Management";
            begin
                if Rec."Start Date" = 0D then
                    exit;
                if Rec."Start Date" < Today then
                    Error('You cannot apply for leave in the past');
                if LeaveCalendarcu.IsNonWorkingDay(Rec."Start Date", false, false, false) then
                    Error('You cannot start your  leave on a non-working day', Rec."Start Date");
                LeaveTypes.Get("Leave Code");
                IF Rec."Days Applied" > 0 then
                    Rec.Validate("End Date", LeaveCalendarcu.BaseCalendarRemoveNonWorkingDays(Rec."Start Date", Rec."Days Applied", leaveTypes."Inclusive of Holidays", leaveTypes."Inclusive of Saturday", leaveTypes."Inclusive of Sunday"));
                if LeaveTypes."Requires Notice" then begin
                    if LeaveTypes."Notice Days" > 0 then begin
                        if Rec."Days Applied" >= LeaveTypes."Days to Require Notice" then
                            if Rec."Start Date" < CalcDate('-' + Format(LeaveTypes."Notice Days") + 'D', Today) then
                                Error('You cannot apply for this leave type before %1 days', LeaveTypes."Notice Days");
                    end;
                end;
                if Rec."End Date" <> 0D then
                    HrLeaveJournalManagement.ValidateLeaveDoesNotOverlap(Rec);

            end;
        }
        field(60; "End Date"; Date)
        {


            trigger OnValidate()
            var
                TempDate: Date;
                HrLeaveJournalManagement: Codeunit "HR Leave Jnl Management";
            begin
                if "End Date" = 0D then
                    exit;
                if Rec."Start Date" <> 0D then
                    HrLeaveJournalManagement.ValidateLeaveDoesNotOverlap(Rec);
                if LeaveTypes.Get("Leave Code") then begin
                    "Return Date" := "End Date" + 1;
                    Validate("Return Date", LeaveCalendarcu.CheckIfEndDateIsNonWorking(Rec."Return Date"));
                    // if LeaveTypes."Special Categorization" in [LeaveTypes."Special Categorization"::Partenity, LeaveTypes."Special Categorization"::Martenity] then
                    //     Error('You cannot modify end date for this type of leave');
                end;

                if "End Date" = 0D then
                    exit;

                // "Return Date" := "Reporting Date";

                Holidays := 0;
                LeaveTypes.Get("Leave Code");
                Weekends := 0;
                TempDate := Rec."Start Date";
                if IanSoftFactory.IanCheckIfItsSickLeave("Leave Code") then
                    exit;

                if LeaveTypes.Get("Leave Code") then begin
                    if LeaveTypes."Max Applicable Days" > 0 then
                        if "Days Applied" > LeaveTypes."Max Applicable Days" then
                            Error('You cannot apply more than %1 Days', LeaveTypes."Max Applicable Days");
                end;


            end;
        }
        field(70; "Application Date"; Date)
        {

        }
        field(71; "Leave balance"; Decimal)
        {

            Editable = false;
        }
        field(73; "User ID"; Code[50])
        {

        }
        field(74; "Half Day on Start Date"; Boolean)
        {

        }
        field(75; "Half Day on End Date"; Boolean)
        {

        }
        field(76; "Total No Of Days"; Decimal)
        {

            Editable = true;

            trigger OnValidate()
            begin
                if "Total No Of Days" = 0 then
                    exit;

                Holidays := 0;
                LeaveTypes.Get("Leave Code");
                Weekends := 0;
                TheDayToday := "Start Date";
                EndDate := CalcDate(Format("Total No Of Days") + 'D', "Start Date");
                while (TheDayToday <= EndDate) do begin
                    if Date.Get(Date."Period Type"::Date, TheDayToday) then begin
                        if ((Date."Period Name" = 'Sunday') or ((Date."Period Name" = 'Saturday'))) then
                            if (not LeaveTypes."Inclusive of Saturday") and (not LeaveTypes."Inclusive of Sunday") then
                                Weekends += 1
                    end;
                    TheDayToday := CalcDate('1D', TheDayToday);
                end;

                // xx
                TheDayToday := "Start Date";
                EndDate := CalcDate(Format("Total No Of Days") + 'D', "Start Date");
                while (TheDayToday <= EndDate) do begin
                    NonWorkingDaysDates.Reset();
                    NonWorkingDaysDates.SetRange(Date, TheDayToday);
                    if NonWorkingDaysDates.FindFirst() then
                        Holidays += 1;
                    TheDayToday := CalcDate('1D', TheDayToday);
                end;

                "Weekend Days" := Weekends;
                Rec.Holidays := Holidays;
                "Days Applied" := "Total No Of Days" - ("Weekend Days" + Rec.Holidays);
                Days := "Total No Of Days" - ("Weekend Days" + Rec.Holidays);
                "End Date" := CalcDate(Format("Total No Of Days") + 'D', "Start Date");
                // "Return Date" := CalcDate(Format("Total No Of Days" + 1) + 'D', "Start Date");
                if Date.Get(Date."Period Type"::Date, "End Date") then begin
                    if (Date."Period Name" = 'Sunday') then
                        "End Date" := CalcDate('-1D', "End Date");
                    if (Date."Period Name" = 'Saturday') then
                        "End Date" := CalcDate('-2D', "End Date");
                end;

                "Reporting Date" := CalcDate(Format("Total No Of Days" + 1) + 'D', "Start Date");
                if Date.Get(Date."Period Type"::Date, "Reporting Date") then begin
                    if (Date."Period Name" = 'Sunday') then
                        "Reporting Date" := CalcDate('-1D', "Reporting Date");
                    if (Date."Period Name" = 'Saturday') then
                        "Reporting Date" := CalcDate('-2D', "Reporting Date");
                end;

                // if Date.Get(Date."Period Type"::Date, "Return Date") then begin
                //     if (Date."Period Name" = 'Sunday') then
                //         "Return Date" := CalcDate('1D', "Return Date");
                //     if (Date."Period Name" = 'Saturday') then
                //         "Return Date" := CalcDate('2D', "Return Date");
                // end;
                LeaveTypes.Get("Leave Code");
                if LeaveTypes."Check Leave Balance" then
                    if Days > "Leave balance" then
                        Error('Days cannot exceed %1', "Leave balance");
                "Balance After" := "Leave balance" - Days;
            end;
        }
        field(77; Holidays; Decimal)
        {

            Editable = false;
        }
        field(78; "Weekend Days"; Decimal)
        {

            Editable = false;
        }
        field(79; Days; Decimal)
        {


            trigger OnValidate()
            var
                IntDays: Integer;
                NewDate: Date;
                HDays: Integer;
                TotDays: Integer;
                i: Integer;
            begin
                TestField("Start Date");
                NewDate := 0D;
                NewDate := "Start Date";
                HDays := 0;
                Weekends := 0;
                IntDays := 0;
                IntDays := Days;
                LeaveTypes.Get("Leave Code");
                if Date.Get(Date."Period Type"::Date, NewDate) then begin
                    if ((Date."Period Name" = 'Sunday') and (LeaveTypes."Inclusive of Sunday" = false)) then
                        NewDate := CalcDate('+1D', NewDate)
                    else
                        if ((Date."Period Name" = 'Saturday') and (LeaveTypes."Inclusive of Saturday" = false)) then begin
                            if LeaveTypes."Inclusive of Sunday" = false then
                                NewDate := CalcDate('+2D', NewDate)
                            else
                                NewDate := CalcDate('+1D', NewDate);
                        end;
                end;
                i := 0;
                repeat
                    if Date.Get(Date."Period Type"::Date, NewDate) then begin
                        if ((Date."Period Name" = 'Sunday') and (LeaveTypes."Inclusive of Sunday" = false)) then begin
                            Weekends += 1;
                            LeaveSetup.Get;
                            LeaveSetup.TestField("Base Calender");
                            BaseCalendarChange.Reset();
                            BaseCalendarChange.SetRange("Base Calendar Code", LeaveSetup."Base Calender");
                            BaseCalendarChange.SetRange(Date, NewDate);
                            if BaseCalendarChange.FindFirst() then begin
                                HDays += 1;
                            end;
                        end else
                            if ((Date."Period Name" = 'Saturday') and (LeaveTypes."Inclusive of Saturday" = false)) then begin
                                Weekends += 1;
                            end else begin
                                LeaveSetup.Get;
                                LeaveSetup.TestField("Base Calender");
                                BaseCalendarChange.Reset();
                                BaseCalendarChange.SetRange("Base Calendar Code", LeaveSetup."Base Calender");
                                BaseCalendarChange.SetRange(Date, NewDate);
                                if BaseCalendarChange.FindFirst() then begin
                                    HDays += 1;
                                end else begin
                                    i += 1;
                                end;
                            end;
                    end;
                    NewDate := CalcDate('+1D', NewDate);
                until i = IntDays;
                Message('Days Applied %1, Weekends %2 Holidays %3 Total Days %4', IntDays, Weekends, HDays, (IntDays + Weekends + HDays));
                "End Date" := CalcDate('+' + Format(IntDays + Weekends + HDays) + 'D', "Start Date");
                Holidays := HDays;
                "Weekend Days" := Weekends;
                "Total No Of Days" := (IntDays + Weekends + HDays);
                "Days Applied" := Days;
                Validate("End Date");
                Validate("Balance After");
            end;
        }
        field(80; "Balance After"; Decimal)
        {

            Editable = false;

            trigger OnValidate()
            begin
                "Balance After" := "Leave balance" - "Days Applied";
                Validate("Reporting Date");
            end;
        }
        field(81; "Return Date"; Date)
        {
            Editable = false;
        }
        field(82; "Reporting Date"; Date)
        {
            Editable = false;

            trigger OnValidate()
            var
                LeaveCalendarLines: Record "Leave Calendar Lines";
                CurrentDate: Date;
                CompanyInformation: Record "Company Information";
                HolidayCount: Integer;
                WeekendCount: Integer;
            begin
                if Date.Get(Date."Period Type"::Date, "End Date") then begin
                    if Date."Period Name" = 'Sunday' then
                        "Reporting Date" := CalcDate('+1D', "End Date")
                    else
                        if Date."Period Name" = 'Saturday' then
                            "Reporting Date" := CalcDate('+2D', "End Date")
                        else
                            if Date."Period Name" = 'Friday' then
                                "Reporting Date" := CalcDate('+3D', "End Date")
                            else
                                "Reporting Date" := CalcDate('+1D', "End Date")
                end;

                CurrentDate := "Start Date";
                EndDate := "End Date";
                while CurrentDate <= EndDate do begin
                    LeaveCalendar.Reset();
                    LeaveCalendar.SetRange("Current Leave Calendar", true);
                    IF LeaveCalendar.FindFirst() then begin
                        LeaveCalendarLines.Reset();
                        LeaveCalendarLines.SetRange(Code, LeaveCalendar."Calendar Code");
                        LeaveCalendarLines.SetRange("Date", CurrentDate);
                        if LeaveCalendarLines.FindFirst() then begin
                            if LeaveCalendarLines."Non Working" then begin
                                if LeaveCalendarLines.Holiday then
                                    HolidayCount += 1
                                else
                                    WeekendCount += 1;
                            end;
                        end;
                        CurrentDate := CalcDate('<+1D>', CurrentDate);
                    end;
                end;

                Rec.Holidays := HolidayCount;
                Rec."Weekend Days" := WeekendCount;
            end;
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
        field(87; "Leave Calender Code"; Code[40])
        {
            TableRelation = "Leave Calendar";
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

            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(91; "System Entry"; Boolean)
        {

        }
        field(92; "Leave Type Decription"; Text[100])
        {

        }
        field(93; "Appointment Date"; Date)
        {

        }
        field(94; "Phone No."; Code[50])
        {

        }
        field(95; "E-Mail Address"; Text[50])
        {

        }
        field(96; Grade; Code[10])
        {

        }
        field(97; "Exceeds Complement"; Boolean)
        {

        }
        field(98; "Posting Date"; Date)
        {

        }
        field(70000; "Nature of Application"; Option)
        {

            OptionCaption = 'Leave Appliction,Leave Reinstatement,Leave Reimbursement';
            OptionMembers = "Leave Appliction","Leave Reinstatement","Leave Reimbursement";
        }
        field(70001; "Calender of Interest"; Code[30])
        {

            Editable = false;
            TableRelation = "Leave Calendar"."Calendar Code" WHERE(Closed = CONST(true));

            trigger OnValidate()
            begin
                LeaveEntries.Reset();
                LeaveEntries.SetRange("Employee No.", Rec."Employee No");
                LeaveEntries.SetRange("Leave Year Code", CalenderCodeFound);
                LeaveEntries.SetRange("Leave Type", "Leave Code");
                if LeaveEntries.FindSet then begin
                    LeaveEntries.CalcSums(Quantity);
                    "Leave Balance Then" := LeaveEntries.Quantity;
                    if LeaveTypes.Get("Leave Code") then begin
                        "Days Droped" := ("Leave Balance Then" - LeaveTypes."Max Carry Forward Days");
                    end;
                end;
            end;
        }
        field(70002; "Days Droped"; Decimal)
        {

            Editable = false;
        }
        field(70003; "Leave Balance Then"; Decimal)
        {

            Editable = false;
        }
        field(70004; "Days to Reinstatement"; Decimal)
        {


            trigger OnValidate()
            begin
                if "Days to Reinstatement" > "Days Droped" then
                    Error('You cannot request reinstatement of more than %1 Days', "Days Droped");
            end;
        }
        field(70005; "Justify Reinstatement"; Text[250])
        {

        }
        field(70006; "Leave Allowance"; Boolean)
        {

            Editable = false;
        }
        field(70007; "Days To Reimburse"; Decimal)
        {


            trigger OnValidate()
            begin
                "Balance After" := "Leave balance" + "Days To Reimburse";
            end;
        }
        field(70008; "Rejection Comments"; Text[250])
        {

        }
        field(70009; "Global Dimension 4 Code"; Code[50])
        {

        }
        field(70010; "Reference No."; Code[50])
        {

        }
        field(70011; "Recall Status"; Option)
        {
            OptionMembers = "Not Recalled","Recall Initiated","Recalled";
            OptionCaption = 'Not Recalled,Recall Initiated,Recalled';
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
        fieldgroup(Brick; "Reference No.", "Employee No", "Employee Name", "Leave Code", "Application No", "Days Applied", "Application Date", Status, "Start Date", "End Date")
        {
        }
        fieldgroup(DropDown; "Reference No.", "Employee No", "Employee Name", "Leave Code", "Application No", "Days Applied", "Application Date", Status, "Start Date", "End Date")
        {

        }

    }

    trigger OnDelete()
    begin
        // if Rec.Status <> Rec.Status::New then
        //     Error('You cannot delete a leave application that has been submitted or approved');
    end;

    trigger OnInsert()
    begin


        if "Nature of Application" in ["Nature of Application"::"Leave Appliction"] then begin
            LeaveSetup.Get;
            LeaveSetup.TestField("Leave Application Nos.");
            if "Application No" = '' then begin
                "Application No" := gCduNoSeriesMgt.GetNextNo(LeaveSetup."Leave Application Nos.", Today, true);
            end;
        end;

        if "Nature of Application" in ["Nature of Application"::"Leave Reimbursement"] then begin
            LeaveSetup.Get;
            LeaveSetup.TestField("Leave Reimbursement Nos.");
            if "Application No" = '' then begin
                "Application No" := NoSeriesManagement.GetNextNo(LeaveSetup."Leave Reimbursement Nos.", Today, true);
            end;
        end;

        if "Nature of Application" in ["Nature of Application"::"Leave Reinstatement"] then begin
            LeaveSetup.Get;
            LeaveSetup.TestField("Leave Reinstatement Nos.");
            if "Application No" = '' then begin
                "Application No" := gCduNoSeriesMgt.GetNextNo(LeaveSetup."Leave Reinstatement Nos.", Today, true);
            end;
        end;



        "Application Date" := Today;
        // IF NOT IanSoftFactory.IanIsWebServiceUser(USERID) THEN BEGIN
        //  UserSetup.GET(USERID);
        //  UserSetup.TESTFIELD("Employee No.");
        //  "Employee No" := UserSetup."Employee No.";
        // END;
        Validate("Employee No");
        "User ID" := UserId;
        "Created By" := UserId;
        "Created On" := Today;
        Validate("Leave Code");
        LeaveCalendar.Reset();
        LeaveCalendar.SetRange("Current Leave Calendar", true);
        if LeaveCalendar.FindFirst() then
            "Leave Calender Code" := LeaveCalendar."Calendar Code"
        else
            Error('No current calender was found');

        if "Nature of Application" in ["Nature of Application"::"Leave Reinstatement"] then begin
            LeaveCalendar.Reset();
            LeaveCalendar.SetRange("Current Leave Calendar", true);
            if LeaveCalendar.FindFirst() then
                CurrentStartDate := LeaveCalendar."Start Date";

            DateToUse := CalcDate('-6M', CurrentStartDate);

            LeaveCalendar.Reset();
            LeaveCalendar.SetRange(Closed, true);
            if LeaveCalendar.FindSet then begin
                repeat
                    if (DateToUse >= LeaveCalendar."Start Date") and (DateToUse <= LeaveCalendar."End Date") then begin
                        CalenderCodeFound := LeaveCalendar."Calendar Code";
                    end;
                until LeaveCalendar.Next = 0;
            end;


            if CalenderCodeFound <> '' then begin
                "Calender of Interest" := CalenderCodeFound;
                Validate("Calender of Interest");
                LeaveEntries.Reset();
                LeaveEntries.SetRange("Employee No.", Rec."Employee No");
                LeaveEntries.SetRange("Leave Year Code", CalenderCodeFound);
                LeaveEntries.SetRange("Leave Type", "Leave Code");
                if LeaveEntries.FindSet then begin
                    LeaveEntries.CalcSums(Quantity);
                    "Leave Balance Then" := LeaveEntries.Quantity;
                    if LeaveTypes.Get("Leave Code") then begin
                        "Days Droped" := ("Leave Balance Then" - LeaveTypes."Max Carry Forward Days");
                    end;
                end;
            end else
                Error('No previous calenders were found');
        end;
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
        LeaveTypes: Record "Leave Types";
        gCduNoSeriesMgt: Codeunit "No. Series";
        gCduCalendarMgt: Codeunit "Calendar Management";
        CompanyInformation: Record "Company Information";
        gDateNextWorkingDate: Date;
        gTxtDescription: Text;
        BaseCalendarChange: Record "Base Calendar Change";
        Date: Record Date;
        Text000: Label 'You cannot rename  %1';
        LeaveSetup: Record "Leave Setup";
        NoSeriesManagement: Codeunit "No. Series";
        CalendarManagement: Codeunit "Calendar Management";
        LeaveEntries: Record "Leave Ledger Entries";
        EmployeeLeaveApplication: Record "leave Application";
        Balance: Decimal;
        Weekends: Integer;
        // Holidays: Integer;
        GeneralSetup: Record "HR Setup";
        AccountingPeriod: Record "Accounting Period";
        EmployeeLeave: Record "leave Application";
        LeaveCalendar: Record "Leave Calendar";
        leaveApplication: Record "leave Application";
        IanSoftFactory: Codeunit IanSoftFactory;
        LeavePlanLines: Record "Leave Plan Lines";
        LeavePlan: Record "Leave Plan";
        NoDays: DateFormula;
        NoDaysString: Text;
        DimensionValue: Record "Dimension Value";
        MinNoEmployee: Integer;
        LeaveTypesCopy: Record "Leave Types";
        TheDayToday: Date;
        TheNextDay: Date;
        EndDate: Date;
        NoWeekendDays: Integer;
        NonWorkingDaysDates: Record "Non Working Days & Dates";
        DaysCounted: Integer;
        InclusiveOfWeekends: Boolean;
        inclusiveOfHolidays: Boolean;
        DateToUse: Date;
        CalenderCodeFound: Code[50];
        CurrentStartDate: Date;
        EmployeeContractDetails: Record "Employee Contract Details";
        NewWeekends: Integer;
        NewHolidays: Integer;
        LeaveCalendarcu: Codeunit "Leave Calendar";

    local procedure IsReturnDateHoliday(ReturnDate: Date): Boolean
    var
        NonWorkingDaysDates: Record "Non Working Days & Dates";
    begin
        NonWorkingDaysDates.Reset();
        NonWorkingDaysDates.SetRange(Date, ReturnDate);
        if NonWorkingDaysDates.FindFirst() then
            exit(true)
        else
            exit(false);
    end;

    local procedure IsDateWeekend(DateToUse: Date): Boolean
    var
        Date: Record Date;
    begin
        if Date.Get(Date."Period Type"::Date, DateToUse) then
            if Date."Period Name" in ['Saturday', 'Sunday'] then
                exit(true)
            else
                exit(false);
    end;

    procedure CountWorkingDaysLeaveRecall(StartDate: Date; EndDate: Date): Decimal
    var
        RecallDays: Decimal;
        NonWorking: Decimal;
        CurrentDate: Date;
        LeaveCalendar: Record "Leave Calendar";
        LeaveCalendarLines: Record "Leave Calendar Lines";
    begin
        // Validate dates
        if (StartDate = 0D) or (EndDate = 0D) then
            exit;
        if EndDate < StartDate then
            Error('End Date cannot be before Start Date.');

        // Initialize variables
        RecallDays := 0;
        NonWorking := 0;
        CurrentDate := StartDate;
        Message(Format(CurrentDate));
        Message(Format(EndDate));
        // Find the current leave calendar
        LeaveCalendar.SetRange("Current Leave Calendar", true);
        if not LeaveCalendar.FindFirst() then
            Error('No current leave calendar found.');

        // Loop through each date in the range
        while CurrentDate <= EndDate do begin
            LeaveCalendar.Reset();
            LeaveCalendar.SetRange("Current Leave Calendar", true);
            IF LeaveCalendar.FindFirst() then begin
                LeaveCalendarLines.Reset();
                LeaveCalendarLines.SetRange(Code, LeaveCalendar."Calendar Code");
                LeaveCalendarLines.SetRange("Date", CurrentDate);
                if LeaveCalendarLines.FindFirst() then begin
                    if not LeaveCalendarLines."Non Working" then
                        RecallDays := RecallDays + 1;
                    if LeaveCalendarLines."Non Working" then
                        NonWorking := NonWorking + 1;
                end; //else
                     //RecallDays += 1; // Assume working day if not in calendar
                CurrentDate := CalcDate('<+1D>', CurrentDate);
            end;
        end;
        Message('Number of Working Days are %1 while Non-Working Days are %2', RecallDays, NonWorking);
        exit(RecallDays);
    end;

}

