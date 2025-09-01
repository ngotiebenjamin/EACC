table 52203612 "leave Recall"
{
    DrillDownPageID = "Leave Recall List";
    LookupPageID = "Leave Recall List";

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            Editable = true;
            NotBlank = false;
            //TableRelation = Employee where("Manager No." = field("Supervisor Code"));
            trigger OnLookup()
            var
                Emp: Record Employee;
            begin
                Emp.Reset();
                Emp.SetRange(Status, Emp.Status::Active);
                Emp.SetRange("Manager No.", Rec."Supervisor Code");

            end;

            trigger OnValidate()
            begin
                if Employee.Get("Employee No") then begin
                    if Employee."No." = Rec."Supervisor Code" then
                        Error('You cannot recall yourself');
                    Employee.TestField(Status, Employee.Status::Active);
                    Employee.TestField("Suspend Leave Application", false);
                    HumanResourcesSetup.Get;
                    if CalcDate(HumanResourcesSetup."Retirement Age", Employee."Birth Date") < Today then
                        Error('You are beyond %1', HumanResourcesSetup."Retirement Age");
                    "Employee Name" := Format(Employee.Title) + Employee.FullName;
                    "Contact Address" := Employee.Address;
                    "Employee Phone No." := Employee."Mobile Phone No.";
                    "Global Dimension 1 Code" := Employee."Global Dimension 1 Code";
                    Validate("Global Dimension 1 Code");
                    //Validate("Supervisor Code", Employee."Manager No.");
                    "Global Dimension 2 Code" := Employee."Global Dimension 2 Code";
                    "Phone No." := Employee."Phone No.";
                    Grade := Employee.Grade;
                    "E-Mail Address" := Employee."E-Mail";
                end;
            end;
        }
        field(2; "Recall No"; Code[30])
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
        field(47; "Supervisor Code"; Code[20])
        {
            //Editable = false;
            Caption = 'Supervisor Staff No.';
            TableRelation = Employee;

            trigger OnValidate()
            begin
                if Employee.Get(Rec."Supervisor Code") then
                    "Supervisor Name" := Employee.FullName();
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
            TableRelation = Employee;

            trigger OnValidate()
            begin
                if Employee.Get(Reliever) then begin
                    if Employee."No." = Rec."Employee No" then
                        Error('You cannot relieve yourself');
                end;

                leaveApplication.Reset();
                leaveApplication.SetRange(Status, leaveApplication.Status::Approved);
                leaveApplication.SetFilter("End Date", '>%1', Rec."Start Date");
                leaveApplication.SetRange("Employee No", Rec.Reliever);
                if leaveApplication.FindFirst() then
                    Error('%1 is on leave between %2 and %3 which is within the period you are applying for', leaveApplication."Employee Name",
                            leaveApplication."Start Date", leaveApplication."End Date");

                LeavePlan.Reset();
                LeavePlan.SetRange("Employee No.", Reliever);
                LeavePlan.SetRange(Status, LeavePlan.Status::Approved);
                LeavePlan.SetRange("Leave Calender Code", Rec."Leave Calender Code");
                if LeavePlan.FindFirst() then begin
                    LeavePlanLines.Reset();
                    LeavePlanLines.SetRange("Plan No.", LeavePlan."Plan No.");
                    LeavePlanLines.SetRange("Employee Code.", LeavePlan."Employee No.");
                    LeavePlanLines.SetFilter("End Date", '>%1', Rec."Start Date");
                    if LeavePlanLines.FindFirst() then
                        Error('%1 has a leave planned between %2 and %3 ', LeavePlanLines."Start Date", LeavePlanLines."End Date");
                end;

                Employee.Reset();
                Employee.SetRange("No.", Reliever);
                if Employee.FindFirst() then begin
                    "Reliever Name" := Employee."First Name" + ' ' + Employee."Last Name";
                end;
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

            InitValue = 'AL';
            TableRelation = "Leave Types".Code;

            trigger OnValidate()
            begin
                if "Leave Code" = '' then
                    exit;

                if LeaveTypes.Get("Leave Code") then begin
                    "Leave Type Decription" := LeaveTypes.Description;
                    if Employee.Get("Employee No") then begin
                        if (LeaveTypes.Gender in [LeaveTypes.Gender::Female]) and (Employee.Gender in [Employee.Gender::Male]) then
                            Error('This Leave type is only applicable by %1', LeaveTypes.Gender);
                        if (LeaveTypes.Gender in [LeaveTypes.Gender::Male]) and (Employee.Gender in [Employee.Gender::Female]) then
                            Error('This Leave type is only applicable by %1', LeaveTypes.Gender);
                        if LeaveTypes."Special Categorization" in [LeaveTypes."Special Categorization"::Compasionate] then begin
                            LeaveTypesCopy.Reset();
                            LeaveTypesCopy.SetRange("Is Annual Leave", true);
                            if LeaveTypesCopy.FindFirst() then begin
                                LeaveCalendar.Reset();
                                LeaveCalendar.SetRange("Current Leave Calendar", true);
                                if LeaveCalendar.FindFirst() then begin
                                    LeaveEntries.Reset();
                                    LeaveEntries.SetRange("Employee No.", Rec."Employee No");
                                    LeaveEntries.SetRange("Leave Year Code", LeaveCalendar."Calendar Code");
                                    if LeaveEntries.FindSet then begin
                                        LeaveEntries.CalcSums(Quantity);
                                        if LeaveEntries.Quantity >= 2 then
                                            Error('You cannot apply for this kind of leave when you have more than 2 annual leave leave balance');
                                    end;
                                end;
                            end;
                        end;
                    end;
                end else
                    "Leave Type Decription" := '';


                //GeneralSetup.GET;
                LeaveCalendar.Reset();
                LeaveCalendar.SetRange("Current Leave Calendar", true);
                if LeaveCalendar.FindFirst() then begin
                    LeaveEntries.Reset();
                    LeaveEntries.SetRange("Employee No.", "Employee No");
                    LeaveEntries.SetRange("Leave Type", "Leave Code");
                    LeaveEntries.SetRange(Closed, false);
                    if LeaveEntries.FindFirst() then begin
                        repeat
                            Balance += LeaveEntries.Quantity;
                        until LeaveEntries.Next = 0;
                    end else
                        Message(LeaveEntries.GetFilters);
                end;// else
                    //Erase('There is No Leave Period Set Up');
                "Leave balance" := Balance;
            end;
        }
        field(58; "Days Applied"; Decimal)
        {

            Editable = true;

            trigger OnValidate()
            begin
                if "Days Applied" > "Leave balance" then
                    Error('You Cannot Apply for more than %1 Days', "Leave balance");

                if "Days Applied" = 0 then begin
                    Holidays := 0;
                    Weekends := 0;
                    "End Date" := 0D;
                    "Reporting Date" := 0D;
                    "Return Date" := 0D;
                    Days := 0;
                    "Balance After" := 0;
                    "Total No Of Days" := 0;
                    exit;
                end;

                Holidays := 0;
                LeaveTypes.Get("Leave Code");
                Weekends := 0;
                TheDayToday := "Start Date";
                DaysCounted := 1;
                //EndDate:=CALCDATE(FORMAT("Days Applied")+'D',CALCDATE('-1D',"Start Date"));
                while (DaysCounted <= "Days Applied") do begin
                    if Date.Get(Date."Period Type"::Date, TheDayToday) then begin
                        if ((Date."Period Name" = 'Sunday') or ((Date."Period Name" = 'Saturday'))) then
                            Weekends += 1
                        else
                            DaysCounted += 1;
                    end;
                    TheDayToday := CalcDate('1D', TheDayToday);
                end;



                TheDayToday := "Start Date";
                while (TheDayToday <= CalcDate(Format("Days Applied" + Weekends) + 'D', "Start Date")) do begin
                    NonWorkingDaysDates.Reset();
                    NonWorkingDaysDates.SetRange(Date, TheDayToday);
                    if NonWorkingDaysDates.FindFirst() then
                        if Date.Get(Date."Period Type"::Date, TheDayToday) then begin
                            if (not (Date."Period Name" = 'Sunday') or (not (Date."Period Name" = 'Saturday'))) then
                                Holidays += 1;
                        end;
                    TheDayToday := CalcDate('1D', TheDayToday);
                end;



                EndDate := CalcDate(Format((Weekends + "Days Applied" + Holidays) - 1) + 'D', "Start Date");
                "End Date" := EndDate;
                "Weekend Days" := Weekends;
                Rec.Holidays := Holidays;
                "Total No Of Days" := ("Days Applied") + "Weekend Days" + Rec.Holidays;
                Days := "Days Applied";
                //"Return Date":=CALCDATE(FORMAT("Total No Of Days"+1)+'D',"Start Date");
                // IF Date.GET(Date."Period Type"::Date,"End Date") THEN BEGIN
                //    IF (Date."Period Name" = 'Sunday')THEN
                //      "End Date":=CALCDATE('-D',"End Date");
                //    IF (Date."Period Name" = 'Saturday')THEN
                //      "End Date":=CALCDATE('+2D',"End Date");
                //    END;

                "Reporting Date" := "End Date";
                if Date.Get(Date."Period Type"::Date, "Reporting Date") then begin
                    if (Date."Period Name" = 'Sunday') then
                        "Reporting Date" := CalcDate('+1D', "Reporting Date");
                    if (Date."Period Name" = 'Saturday') then
                        "Reporting Date" := CalcDate('+2D', "Reporting Date");
                    if (Date."Period Name" = 'Friday') then
                        "Reporting Date" := CalcDate('+3D', "Reporting Date");
                end;

                "Return Date" := "Reporting Date";
                if Days > "Leave balance" then
                    Error('Days cannot exceed %1', "Leave balance");
                "Balance After" := "Leave balance" - Days;


                if "Days Applied" < 0 then
                    "Days Applied" := 0;
                Validate("Balance After");
            end;
        }
        field(59; "Start Date"; Date)
        {


            trigger OnValidate()
            var
                TempDate: Date;
            begin
                if "Start Date" = 0D then
                    exit;



                if UserSetup.Get(UserId) then
                    if not UserSetup."Apply Leave Later Dater" then
                        if "Start Date" <= Today then
                            Error('Please Use a future Date for Applications');
                if (("Start Date" > "End Date") and ("End Date" <> 0D)) then begin
                    Error('Start Date Cannot be After End Date');
                end;



                if LeaveTypes.Get("Leave Code") then begin
                    if LeaveTypes."Special Categorization" in [LeaveTypes."Special Categorization"::Partenity] then begin
                        LeaveTypes.TestField(Days);
                        NoDaysString := Format(Format(LeaveTypes.Days) + 'D');
                        if Evaluate(NoDays, NoDaysString) then
                            "End Date" := CalcDate(NoDays, "Start Date");
                        "Days Applied" := LeaveTypes.Days;
                        Days := LeaveTypes.Days;
                        "Total No Of Days" := 90;
                        "Weekend Days" := 0;
                        Rec.Holidays := 0;
                        "Balance After" := 0;
                        exit;
                    end;
                    if LeaveTypes."Special Categorization" in [LeaveTypes."Special Categorization"::Martenity] then begin
                        LeaveTypes.TestField(Days);
                        NoDaysString := Format(Format(LeaveTypes.Days) + 'D');
                        if Evaluate(NoDays, NoDaysString) then
                            "End Date" := CalcDate(NoDays, "Start Date");
                        "Days Applied" := LeaveTypes.Days;
                        Days := LeaveTypes.Days;
                        "Total No Of Days" := 90;
                        "Weekend Days" := 0;
                        Rec.Holidays := 0;
                        "Balance After" := 0;
                        exit;
                    end;
                end;

                if (("Start Date" <> 0D) and ("End Date" <> 0D)) then
                    "Total No Of Days" := "End Date" - "Start Date";
                Holidays := 0;
                LeaveTypes.Get("Leave Code");

                leaveApplication.Reset();
                leaveApplication.SetRange("Employee No", Rec."Employee No");
                leaveApplication.SetRange("Leave Calender Code", Rec."Leave Calender Code");
                leaveApplication.SetRange(Status, leaveApplication.Status::Approved);
                leaveApplication.SetFilter("End Date", '%1..%2', Rec."Start Date", Rec."End Date");
                if leaveApplication.FindFirst() then begin
                    Error('You have already applied for %1 Leave between %2 and %3', leaveApplication."Leave Code", leaveApplication."Start Date"
                          , leaveApplication."End Date");
                end;


                if xRec."Start Date" <> Rec."Start Date" then
                    Validate("Days Applied");

                /*
                Weekends:=0;
                TempDate:="Start Date";
                IF "End Date"<>0D THEN BEGIN
                  REPEAT
                    IF Date.GET(Date."Period Type"::Date,TempDate) THEN BEGIN
                      IF ((Date."Period Name" = 'Sunday') AND (LeaveTypes."Inclusive of Sunday"=FALSE)) THEN
                        Weekends+=1;
                      IF ((Date."Period Name" = 'Saturday') AND (LeaveTypes."Inclusive of Saturday"=FALSE)) THEN
                        Weekends+=1;
                    END;
                    TempDate:=CALCDATE('+1D',TempDate);
                  UNTIL TempDate ="End Date";
                END;
                GeneralSetup.GET;
                GeneralSetup.TESTFIELD("Leave Base Calendar");
                BaseCalendarChange.Reset();
                BaseCalendarChange.SETRANGE(Code,GeneralSetup."Leave Base Calendar");
                IF BaseCalendarChange.FindFirst() then BEGIN
                  REPEAT
                    IF ((BaseCalendarChange.Date_ >="Start Date") AND (BaseCalendarChange.Date_<="End Date")) THEN
                      Holidays+=1;
                  UNTIL BaseCalendarChange.NEXT = 0;
                END;
                "Weekend Days":=Weekends;
                "Days Applied":="Total No Of Days"-Holidays-Weekends;
                VALIDATE("Days Applied");
                */

            end;
        }
        field(60; "End Date"; Date)
        {


            trigger OnValidate()
            var
                TempDate: Date;
            begin
                if "End Date" = 0D then
                    exit;
                leaveApplication.Reset();
                leaveApplication.SetFilter(Status, '=%1|=%2', leaveApplication.Status::"Pending Approval", leaveApplication.Status::Approved);
                leaveApplication.SetRange("Employee No", Rec."Employee No");
                leaveApplication.SetRange("Start Date", Rec."Start Date", Rec."End Date");
                if leaveApplication.FindFirst() then
                    Error('You have applied leave No. %1 of type %2 at the same date', leaveApplication."Application No", leaveApplication."Leave Type Decription");

                if LeaveTypes.Get("Leave Code") then begin
                    if LeaveTypes."Special Categorization" in [LeaveTypes."Special Categorization"::Partenity, LeaveTypes."Special Categorization"::Martenity] then
                        Error('You cannot modify end date for this type of leave');
                end;

                if "End Date" = 0D then
                    exit;

                if (("Start Date" > "End Date") and ("End Date" <> 0D)) then begin
                    Error('Start Date Cannot be After End Date');
                end;
                if (("Start Date" <> 0D) and ("End Date" <> 0D)) then begin
                    "Total No Of Days" := ("End Date" - "Start Date") + 1;
                end;

                Holidays := 0;
                LeaveTypes.Get("Leave Code");
                Weekends := 0;
                TempDate := Rec."Start Date";
                if Date.Get(Date."Period Type"::Date, TempDate) then begin
                    if ((Date."Period Name" = 'Sunday') and (LeaveTypes."Inclusive of Sunday" = false)) then
                        TempDate := CalcDate('+1D', TempDate)
                    else
                        if ((Date."Period Name" = 'Saturday') and (LeaveTypes."Inclusive of Saturday" = false)) then begin
                            if LeaveTypes."Inclusive of Sunday" = false then
                                TempDate := CalcDate('+2D', TempDate)
                            else
                                TempDate := CalcDate('+1D', TempDate);
                        end;
                end;

                if TempDate <> 0D then begin
                    repeat
                        if Date.Get(Date."Period Type"::Date, TempDate) then begin
                            if ((Date."Period Name" = 'Sunday') and (LeaveTypes."Inclusive of Sunday" = false)) then
                                Weekends += 1;
                            if ((Date."Period Name" = 'Saturday') and (LeaveTypes."Inclusive of Saturday" = false)) then
                                Weekends += 1;
                        end;
                        TempDate := CalcDate('+1D', TempDate);
                    until TempDate = "End Date";
                end;
                LeaveSetup.Get;
                LeaveSetup.TestField("Base Calender");
                BaseCalendarChange.Reset();
                BaseCalendarChange.SetRange("Base Calendar Code", LeaveSetup."Base Calender");
                if BaseCalendarChange.FindFirst() then begin
                    repeat
                        if ((BaseCalendarChange.Date >= "Start Date") and (BaseCalendarChange.Date <= "End Date")) then begin
                            Holidays += 1;
                        end;
                    until BaseCalendarChange.Next = 0;
                end;
                "Weekend Days" := Weekends;
                LeaveTypes.Get("Leave Code");
                if LeaveTypes."Inclusive of Holidays" and LeaveTypes."Inclusive of Saturday" and LeaveTypes."Inclusive of Sunday" then begin
                    Weekends := 0;
                    Holidays := 0;
                end;
                "Days Applied" := "Total No Of Days" - Holidays - Weekends;

                if IanSoftFactory.IanCheckIfItsSickLeave("Leave Code") then
                    exit;

                if LeaveTypes.Get("Leave Code") then begin
                    if LeaveTypes."Max Applicable Days" > 0 then
                        if "Days Applied" > LeaveTypes."Max Applicable Days" then
                            Error('You cannot apply more than %1 Days', LeaveTypes."Max Applicable Days");
                end;

                Validate("Days Applied");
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
                "Return Date" := CalcDate(Format("Total No Of Days" + 1) + 'D', "Start Date");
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

                if Date.Get(Date."Period Type"::Date, "Return Date") then begin
                    if (Date."Period Name" = 'Sunday') then
                        "Return Date" := CalcDate('1D', "Return Date");
                    if (Date."Period Name" = 'Saturday') then
                        "Return Date" := CalcDate('2D', "Return Date");
                end;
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
        }
        field(88; Posted; Boolean)
        {
        }
        field(89; "Approval Entries"; Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE("Document No." = FIELD("Recall No")));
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
        field(99; "Leave No.To Recall"; Code[20])
        {

            TableRelation = "leave Application"."Application No" WHERE(Status = CONST(Approved),
                                                                        //Posted = CONST(true),
                                                                        "Employee No" = FIELD("Employee No"),
                                                                        "Recall Status" = const("Not Recalled")
                                                                       // ,"Nature of Application" = CONST("Leave Appliction")
                                                                       );
            trigger OnValidate()
            begin
                leaveRecalls.Reset();
                leaveRecalls.SetRange(Status, leaveRecalls.Status::Approved);
                leaveRecalls.SetRange("Leave No.To Recall", Rec."Leave No.To Recall");
                if leaveRecalls.FindSet then begin
                    leaveRecalls.CalcSums("Days To Recall");
                end;

                if EmployeeLeaveApplication.Get("Leave No.To Recall") then begin
                    if EmployeeLeaveApplication."End Date" < Today then
                        Error('You are not allowed to recall a past leave.');
                    "Balance To recall" := EmployeeLeaveApplication."Days Applied" - leaveRecalls."Days To Recall";
                    "Start Date" := EmployeeLeaveApplication."Start Date";
                    "End Date" := EmployeeLeaveApplication."End Date";
                    "Reporting Date" := EmployeeLeaveApplication."Reporting Date";
                    Reliever := EmployeeLeaveApplication.Reliever;
                    Validate(Reliever);
                end;

                if EmployeeLeaveApplication.Get("Leave No.To Recall") then begin
                    Rec.TransferFields(EmployeeLeaveApplication, false);
                    Rec."Reporting Date" := EmployeeLeaveApplication."Reporting Date";
                    LeaveCalendar.Reset();
                    LeaveCalendar.SetRange("Current Leave Calendar", true);
                    LeaveCalendar.findfirst();
                    LeaveEntries.Reset();
                    LeaveEntries.SetRange("Employee No.", "Employee No");//MESSAGE('df %1',EmployeeLeaveApplication."Employee No");
                    LeaveEntries.SetRange("Leave Type", "Leave Code");
                    LeaveEntries.SetRange("Leave Year Code", Rec."Leave Calender Code");
                    if LeaveEntries.FindSet then begin
                        LeaveEntries.CalcSums(Quantity);
                    end;
                    "Leave balance" := LeaveEntries.Quantity;
                    "Balance After" := "Leave balance";
                    Status := Status::New;
                    Posted := false;
                    "User ID" := UserId;
                    EmployeeLeaveApplication."Recall Status" := EmployeeLeaveApplication."Recall Status"::"Recall Initiated";
                    EmployeeLeaveApplication.Modify();
                end;
            end;
        }
        field(100; "Recall From"; Date)
        {
            trigger OnValidate()
            var
                LeaveApplication: Record "Leave Application";
                IncludesNonWorkingDays: Boolean;
            begin
                CheckIfPickedDateIsNonWorkingDay("Recall From");
                Rec.TestField("Leave No.To Recall");
                Rec.TestField("Employee No");
                if Rec."Recall From" < Rec."Start Date" then
                    Error('Recall From date cannot be less than the start date of the leave application');
                if Rec."Recall From" > Rec."End Date" then
                    Error('Recall From date cannot be greater than the end date of the leave application');
                leaveTypes.Get(Rec."Leave Code");
                if LeaveCalendarcu.IsNonWorkingDay(Rec."Recall From", leaveTypes."Inclusive of Holidays", leaveTypes."Inclusive of Saturday", leaveTypes."Inclusive of Sunday") then
                    Error('Recall From date cannot be a non-working day');
                if Rec."Days To Recall" > 0 then begin
                    Rec.Validate("Recall To", LeaveCalendarcu.BaseCalendarRemoveNonWorkingDays(Rec."Recall From", Rec."Days To Recall", leaveTypes."Inclusive of Holidays", leaveTypes."Inclusive of Saturday", leaveTypes."Inclusive of Sunday"));
                end;
            end;
        }
        field(101; "Days To Recall"; Integer)
        {


            trigger OnValidate()
            begin
                if "Days To Recall" > "Days Applied" then
                    Error('Days to recall cannot be higher than %1', "Days Applied");
                if "Days To Recall" > "Balance To recall" then
                    Error('Days to recall cannot be higher than %1', "Balance To recall");
                "Balance After" := "Leave balance" + "Days To Recall";
                if Rec."Recall From" <> 0D then
                    Rec.Validate("Recall From");
                // IF EmployeeLeaveApplication.GET("Leave No.To Recall") THEN
                //  IF NOT (EmployeeLeaveApplication."Approval Status" IN [EmployeeLeaveApplication."Approval Status"::Approved]) THEN
                //    EmployeeLeaveApplication.TESTFIELD("Approval Status",EmployeeLeaveApplication."Approval Status"::Approved);
            end;
        }
        field(102; "Balance To recall"; Integer)
        {

        }
        field(103; "Recall To"; Date)
        {
            trigger OnValidate()
            var
                LeaveCalendarcu: Codeunit "Leave Calendar";
                LeaveTypes: Record "Leave Types";
                LeaveCalendar: Record "Leave Calendar";
                LeaveCalendarLines: Record "Leave Calendar Lines";
            begin
                CheckIfPickedDateIsNonWorkingDay("Recall To");
                LeaveTypes.Get(Rec."Leave Code");
                if "Recall From" <> 0D then
                    if "Recall To" < "Recall From" then
                        Error('Recall To date cannot be greater than Recall From');
                if Rec."Recall To" > Rec."End Date" then
                    Error('Recall To date cannot be greater than the end date of the leave application');
                if Rec."Recall From" > Rec."End Date" then
                    Error('Recall From date cannot be greater than the end date of the leave application');
                //if Rec."Days To Recall" = 0 then begin
                Rec."Days To Recall" := LeaveCalendarcu.CountWorkingDaysLeaveRecall(Rec."Recall From", Rec."Recall To");
                //end;
            end;
        }
        field(104; "Creator No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Recall No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        if Posted then
            Error('You cannot delete a posted leave recall');
    end;

    trigger OnInsert()

    begin
        LeaveSetup.Get;
        LeaveSetup.TestField("Leave Recall");
        if "Recall No" = '' then begin
            "Recall No" := NoSeriesManagement.GetNextNo(LeaveSetup."Leave Recall", Today, true);
        end;

        "Application Date" := Today;
        if not IanSoftFactory.IanIsWebServiceUser(UserId) then begin
            UserSetup.Get(UserId);
            UserSetup.TestField("Employee No.");
            "Supervisor Code" := UserSetup."Employee No.";
            if Employee.Get("Supervisor Code") then
                "Supervisor Name" := Employee."First Name" + ' ' + Employee."Middle Name" + ' ' + Employee."Last Name";
        end;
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
        Holidays: Integer;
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
        leaveRecalls: Record "leave Recall";
        LeaveCalendarcu: Codeunit "Leave Calendar";

    local procedure CheckIfPickedDateIsNonWorkingDay(DateToCheck: Date)
    var
        LeaveCalendar: Record "Leave Calendar";
        LeaveCalendarLines: Record "Leave Calendar Lines";
    begin
        LeaveCalendar.Reset();
        LeaveCalendar.SetRange("Current Leave Calendar", true);
        IF LeaveCalendar.FindFirst() then begin
            LeaveCalendarLines.Reset();
            LeaveCalendarLines.SetRange(Code, LeaveCalendar."Calendar Code");
            LeaveCalendarLines.SetRange(Date, DateToCheck);
            if LeaveCalendarLines.FindFirst() then begin
                if LeaveCalendarLines."Non Working" then
                    Error('You cannot recall on a Non Working Day');
            end;
        end;
    end;
}

