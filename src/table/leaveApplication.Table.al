table 52203602 "leave Application"

{
    DrillDownPageID = "Leave Application List";
    LookupPageID = "Leave Application List";
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Employee No"; Code[20])
        {
            Editable = true;
            NotBlank = false;
            TableRelation = Employee;

            trigger OnValidate()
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
                    "Global Dimension 1 Code" := Employee."Global Dimension 1 Code";
                    Validate("Global Dimension 1 Code");
                    Validate("Supervisor Code", Employee."Manager No.");
                    "Global Dimension 2 Code" := Employee."Global Dimension 2 Code";
                    "Phone No." := Employee."Phone No.";
                    Grade := Employee.Grade;
                    "E-Mail Address" := Employee."E-Mail";
                    Validate("Leave Code");
                end;

                UserSetup.Reset();
                UserSetup.SetRange("Employee No.", Rec."Employee No");
                if UserSetup.FindFirst() then
                    "User ID" := UserSetup."User ID";


                EmployeeLeaveApplication.Reset();
                EmployeeLeaveApplication.SetRange("Employee No", Rec."Employee No");
                EmployeeLeaveApplication.SetFilter(Status, '%1|%2', EmployeeLeaveApplication.Status::New, EmployeeLeaveApplication.Status::"Pending Approval");
                EmployeeLeaveApplication.SetRange("Leave Calender Code", Rec."Leave Calender Code");
                EmployeeLeaveApplication.SetRange("Nature of Application", EmployeeLeaveApplication."Nature of Application"::"Leave Appliction");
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
                leaveApplication.SetFilter(Status, '%1|%2', leaveApplication.Status::Approved, leaveApplication.Status::"Pending Approval");
                //leaveApplication.SETFILTER("Start Date",'%1..%2',Rec."Start Date",Rec."End Date");
                leaveApplication.SetRange("Employee No", Rec.Reliever);
                if leaveApplication.FindSet then begin
                    repeat
                        if ((leaveApplication."Start Date" <= Rec."Start Date") and (leaveApplication."End Date" >= Rec."End Date")) or
                          ((leaveApplication."End Date" >= Rec."Start Date") and (leaveApplication."End Date" <= Rec."End Date")) then
                            Error('%1 is on leave between %2 and %3 which is within the period you are applying for', leaveApplication."Employee Name",
                                    leaveApplication."Start Date", leaveApplication."End Date");
                    until leaveApplication.Next = 0;
                end;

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
            DataClassification = CustomerContent;
            InitValue = 'ANNUAL';
            TableRelation = "Leave Types".Code;

            trigger OnValidate()
            begin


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
                        LeaveEntries.SetRange("Employee No.", "Employee No");
                        LeaveEntries.SetRange("Leave Type", "Leave Code");
                        LeaveEntries.SetRange(Closed, false);
                        if LeaveEntries.FindFirst() then begin
                            LeaveEntries.CalcSums(Quantity);
                            Balance := LeaveEntries.Quantity;
                        end;// ELSE MESSAGE(LeaveEntries.GETFILTERS);
                    end;/* else
                        Erase('There is No Leave Period Set Up');*/
                    "Leave balance" := Balance;
                end;

                if "Nature of Application" in ["Nature of Application"::"Leave Reinstatement"] then begin
                    Validate("Calender of Interest");
                    "Days to Reinstatement" := 0;
                end;
            end;
        }
        field(58; "Days Applied"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = true;

            trigger OnValidate()
            var
                ContractFound: Boolean;
                TheCurrentDate: Date;
                IsWeekend: Boolean;
                IsHoliday: Boolean;
                IntCount: Integer;
            begin
                Rec.Holidays := 0;
                Rec."Weekend Days" := 0;
                LeaveTypes.Get("Leave Code");
                if LeaveTypes."Check Leave Balance" then begin
                    if "Days Applied" > "Leave balance" then
                        Error('You Cannot Apply for more than %1 Days', "Leave balance");
                end;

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

                if LeaveTypes.Get("Leave Code") then begin
                    InclusiveOfWeekends := LeaveTypes."Inclusive of Non Working Days";
                    inclusiveOfHolidays := LeaveTypes."Inclusive of Holidays";
                end;


                while (DaysCounted <= "Days Applied") do begin
                    if Date.Get(Date."Period Type"::Date, TheDayToday) then begin
                        if (((Date."Period Name" = 'Sunday') or ((Date."Period Name" = 'Saturday')))) and (not InclusiveOfWeekends) then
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
                            if ((not (Date."Period Name" = 'Sunday') or (not (Date."Period Name" = 'Saturday')))) and (not inclusiveOfHolidays) then
                                Holidays += 1;
                        end;
                    TheDayToday := CalcDate('1D', TheDayToday);
                end;


                EndDate := CalcDate(Format((Weekends + "Days Applied" + Holidays) - 1) + 'D', "Start Date");

                TheCurrentDate := EndDate;
                NewHolidays := 0;
                NewWeekends := 0;
                if IsReturnDateHoliday(TheCurrentDate) or IsDateWeekend(TheCurrentDate) then begin
                    while IsReturnDateHoliday(TheCurrentDate) or IsDateWeekend(TheCurrentDate) do begin
                        if IsDateWeekend(TheCurrentDate) then
                            NewWeekends += 1;
                        if IsReturnDateHoliday(TheCurrentDate) then
                            NewHolidays += 1;
                        TheCurrentDate := CalcDate('1D', TheCurrentDate);
                    end;
                    EndDate := CalcDate(Format((NewWeekends - 1) + NewHolidays) + 'D', EndDate);
                end;



                "End Date" := EndDate;
                "Weekend Days" := Weekends + NewWeekends;
                if Holidays >= 1 then
                    Rec.Holidays := Holidays + NewHolidays
                else
                    Rec.Holidays := Holidays;
                "Total No Of Days" := ("Days Applied") + "Weekend Days" + Rec.Holidays;
                Days := "Days Applied";

                "Reporting Date" := "End Date";
                if Date.Get(Date."Period Type"::Date, "Reporting Date") then begin
                    if (Date."Period Name" = 'Sunday') then
                        "Reporting Date" := CalcDate('+1D', "Reporting Date");
                    if (Date."Period Name" = 'Saturday') then
                        "Reporting Date" := CalcDate('+2D', "Reporting Date");
                    if (Date."Period Name" = 'Friday') then
                        "Reporting Date" := CalcDate('+3D', "Reporting Date");
                end;


                if IsReturnDateHoliday("Reporting Date") then begin
                    "Reporting Date" := CalcDate('+1D', "Reporting Date");
                end;

                "Return Date" := "Reporting Date";
                LeaveTypes.Get("Leave Code");
                if not (LeaveTypes."Special Categorization" in [LeaveTypes."Special Categorization"::Unpaid,
                                                                LeaveTypes."Special Categorization"::Study,
                                                                LeaveTypes."Special Categorization"::CPD,
                                                                LeaveTypes."Special Categorization"::Compensatory,
                                                                LeaveTypes."Special Categorization"::Partenity,
                                                                LeaveTypes."Special Categorization"::Martenity]) then begin
                    LeaveTypes.Get("Leave Code");
                    if "Days Applied" > "Leave balance" then
                        if LeaveTypes."Check Leave Balance" then
                            Error('Days cannot exceed your leave balance of %1', "Leave balance");
                end else
                    if "Days Applied" > LeaveTypes.Days then
                        Error('Maximum applicable days are %1', LeaveTypes.Days);


                if LeaveTypes.Get("Leave Code") then
                    if LeaveTypes."Minimum Applicable Days" > 0 then
                        if "Days Applied" < LeaveTypes."Minimum Applicable Days" then
                            Error('You cannot apply for less than %1 days', LeaveTypes."Minimum Applicable Days");

                if "Days Applied" < 0 then
                    "Days Applied" := 0;
                Validate("Balance After");



                ContractFound := false;

                EmployeeContractDetails.Reset();
                EmployeeContractDetails.SetRange("Employee No", Rec."Employee No");
                EmployeeContractDetails.SetFilter("Contract Status", '=%1|=%2', EmployeeContractDetails."Contract Status"::Inactive, EmployeeContractDetails."Contract Status"::Active);
                if EmployeeContractDetails.FindFirst() then begin
                    repeat
                        if EmployeeContractDetails."Contract End Date" > Rec."End Date" then begin
                            ContractFound := true;
                            exit;
                        end;
                    until EmployeeContractDetails.Next = 0;
                end;
                if not ContractFound then
                    Error('you cannot apply for days that exceeds your contract duration [%1]', Rec."Employee No");
            end;
        }
        field(59; "Start Date"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                TempDate: Date;
            begin
                if "Start Date" = 0D then
                    exit;

                if xRec."Start Date" <> 0D then begin
                    leaveApplication.Reset();
                    leaveApplication.SetRange(Status, leaveApplication.Status::Approved);
                    leaveApplication.SetRange("Employee No", Rec."Employee No");
                    leaveApplication.SetRange("Leave Calender Code", Rec."Leave Calender Code");
                    if leaveApplication.FindSet then begin
                        repeat
                            if (Rec."Start Date" >= leaveApplication."Start Date") and (Rec."Start Date" <= leaveApplication."End Date") then
                                Error('You have already applied for leave on the selected period');
                        until leaveApplication.Next = 0;
                    end;
                end;

                if xRec."Start Date" <> Rec."Start Date" then begin
                    if Rec."Start Date" <> 0D then
                        Validate("Days Applied");
                    //    Days:=0;
                    //    "Days Applied":=0;
                    //    "End Date":=0D;
                    //    "Reporting Date":=0D;
                    //    Rec.MODIFY(TRUE);
                end;

                if LeaveTypes.Get("Leave Code") then begin
                    if not LeaveTypes."Back Date" then begin
                        if "Start Date" < Today then
                            Error('Please Use a future Date for Applications');
                    end else begin
                        if "Start Date" < CalcDate(Format('-' + Format(LeaveTypes."Days to back date")) + 'D', Today) then
                            Error('Please Use a future Date for Applications');
                    end;
                end;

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
                        "Total No Of Days" := LeaveTypes.Days;
                        //          IF Days>"Leave balance" THEN
                        //            ERROR('You have no suficient leave balance');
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
                        "Total No Of Days" := LeaveTypes.Days;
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
            DataClassification = CustomerContent;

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
            DataClassification = CustomerContent;
        }
        field(71; "Leave balance"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(73; "User ID"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(74; "Half Day on Start Date"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(75; "Half Day on End Date"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(76; "Total No Of Days"; Decimal)
        {
            DataClassification = CustomerContent;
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
                LeaveTypes.Get("Leave Code");
                if LeaveTypes."Check Leave Balance" then
                    if Days > "Leave balance" then
                        Error('Days cannot exceed %1', "Leave balance");
                "Balance After" := "Leave balance" - Days;
            end;
        }
        field(77; Holidays; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(78; "Weekend Days"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(79; Days; Decimal)
        {
            DataClassification = CustomerContent;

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
            DataClassification = CustomerContent;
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
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(91; "System Entry"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(92; "Leave Type Decription"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(93; "Appointment Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(94; "Phone No."; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(95; "E-Mail Address"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(96; Grade; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(97; "Exceeds Complement"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(98; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(70000; "Nature of Application"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Leave Appliction,Leave Reinstatement,Leave Reimbursement';
            OptionMembers = "Leave Appliction","Leave Reinstatement","Leave Reimbursement";
        }
        field(70001; "Calender of Interest"; Code[30])
        {
            DataClassification = CustomerContent;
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
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(70003; "Leave Balance Then"; Decimal)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(70004; "Days to Reinstatement"; Decimal)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Days to Reinstatement" > "Days Droped" then
                    Error('You cannot request reinstatement of more than %1 Days', "Days Droped");
            end;
        }
        field(70005; "Justify Reinstatement"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(70006; "Leave Allowance"; Boolean)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(70007; "Days To Reimburse"; Decimal)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                "Balance After" := "Leave balance" + "Days To Reimburse";
            end;
        }
        field(70008; "Rejection Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(70009; "Global Dimension 4 Code"; Code[50])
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
        InclusiveOfWeekends: Boolean;
        inclusiveOfHolidays: Boolean;
        DateToUse: Date;
        CalenderCodeFound: Code[50];
        CurrentStartDate: Date;
        EmployeeContractDetails: Record "Employee Contract Details";
        NewWeekends: Integer;
        NewHolidays: Integer;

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
}

