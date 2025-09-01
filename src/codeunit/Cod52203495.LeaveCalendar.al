codeunit 52203495 "Leave Calendar"
{
    trigger OnRun()
    begin
    end;

    Procedure BaseCalendarRemoveNonWorkingDays("Start Date": Date; "No. of Days": Decimal; "Includes Holidays": Boolean; "Includes Saturday": Boolean; "Includes Sunday": Boolean) "End Date": Date
    var
        HumanResSetup: Record "Human Resources Setup";
        Weekend: Decimal;
        Holidays: Decimal;
        Saturdays: Decimal;
        Sundays: Decimal;
        FromDate: Date;
        ToDate: Date;
        TotalDays: Decimal;
        DaysCount: Decimal;
        CompanyInformation: Record "Company Information";
    begin
        DaysCount := 0;
        while DaysCount < "No. of Days" do begin
            ToDate := "Start Date" + DaysCount;
            if IsNonWorkingDay(ToDate, "Includes Holidays", "Includes Saturday", "Includes Sunday") then
                "No. of Days" := "No. of Days" + 1;
            DaysCount := DaysCount + 1;
        end;

        ToDate := "Start Date" + ("No. of Days" - 1);


        exit(ToDate);
    end;

    procedure SubtractDates(StartDate: Date; EndDate: Date; IncludesNonWorkingDays: Boolean): Decimal
    var
        NoOfDays: Decimal;
        CurrentDate: Date;
    begin
        NoOfDays := 0;
        if IncludesNonWorkingDays then begin
            NoOfDays := EndDate - StartDate + 1;
            exit(NoOfDays);
        end;
        CurrentDate := StartDate;
        while CurrentDate <= EndDate do begin
            if not IsNonWorkingDay(CurrentDate, false, false, false) then
                NoOfDays := NoOfDays + 1;
            CurrentDate := CurrentDate + 1;
        end;
        exit(NoOfDays);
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

    Procedure CheckIfEndDateIsNonWorking("End Date": Date) EndDate: Date
    var
        NoOfDays: Decimal;
    begin
        NoOfDays := 0;
        while IsNonWorkingDay("End Date", false, false, false) do begin
            NoOfDays := NoOfDays + 1;
            "End Date" := "End Date" + 1;
        end;
        EndDate := "End Date";
        exit(EndDate);
    end;


    procedure IsNonWorkingDay(DateToCheck: Date; "Includes Holidays": Boolean; "Includes Saturday": Boolean; "Includes Sunday": Boolean): Boolean
    var
        CompanyInformation: Record "Company Information";
        CalendarMgmt: Codeunit "Calendar Management";
        IsNonworking: Boolean;
        CustomizedCalendarChange: Record "Customized Calendar Change";
    begin
        CompanyInformation.Get();
        CompanyInformation.TestField("Base Calendar Code");
        CalendarMgmt.SetSource(CompanyInformation, CustomizedCalendarChange);
        IsNonworking := CalendarMgmt.IsNonworkingDay(DateToCheck, CustomizedCalendarChange);
        if IsNonworking then begin
            if (not "Includes Saturday") and (GetDay(DateToCheck) = 6) then
                exit(true);
            if (not "Includes Sunday") and (GetDay(DateToCheck) = 7) then
                exit(true);
            if (not "Includes Holidays") then// and (TempCustomizedCalEntry."Recurring System" = TempCustomizedCalEntry."Recurring System"::"Annual Recurring") then
                exit(true);
        end;
        exit(false);
    end;


    procedure GetDay(DateToCheck: Date) Day: Integer
    var
        DateTable: Record Date;
    begin
        DateTable.SetRange("Period Type", DateTable."Period Type"::Date);
        DateTable.SetRange("Period Start", DateToCheck);
        if DateTable.FindFirst() then
            Day := DateTable."Period No.";
    end;

    procedure CreateAndSend(var LeaveApplication: Record "Leave Application")
    var
        TempEmailItem: Record "Email Item" temporary;
        OfficeMgt: Codeunit "Office Management";
    begin
        if LeaveApplication."Application No" = '' then
            Error(NoLeaveSelectedErr);
        if CreateRequest(TempEmailItem, LeaveApplication) then begin
            Session.LogMessage('0000ACX', SendToCalendarTelemetryTxt, Verbosity::Normal, DataClassification::SystemMetadata, TelemetryScope::ExtensionPublisher, 'Category', LeaveApplication."Global Dimension 2 Code");
            TempEmailItem.Send(true, Enum::"Email Scenario"::Default);
        end;
    end;

    var
    procedure CreateRequest(var TempEmailItem: Record "Email Item" temporary; LeaveApplication: Record "Leave Application"): Boolean
    var
        Email: Text[80];
    begin
        if LeaveApplication."Application No" = '' then
            Error(NoLeaveSelectedErr);
        Email := GetHREmail();
        if Email <> '' then begin
            GenerateEmail(TempEmailItem, Email, false, LeaveApplication);
            exit(true);
        end;
    end;

    local procedure GetHREmail(): Text[80]
    var
        HRSetup: Record "Human Resources Setup";
        LocalUser: Record User;
    begin
        HRSetup.Get();
        exit(HRSetup."HR E-Mail");
    end;

    local procedure GenerateEmail(var TempEmailItem: Record "Email Item" temporary; RecipientEmail: Text[80]; Cancel: Boolean; LeaveApplication: Record "Leave Application")
    var
        TempBlob: Codeunit "Temp Blob";
        Stream: OutStream;
        InStream: Instream;
        ICS: Text;
    begin
        ICS := GenerateICS(Cancel, LeaveApplication);
        TempBlob.CreateOutStream(Stream, TextEncoding::UTF8);
        Stream.Write(ICS);
        TempBlob.CreateInStream(InStream);
        TempEmailItem.Initialize;
        TempEmailItem.Subject := StrSubstNo('%1 LEAVE: %2', LeaveApplication."Leave Code", LeaveApplication."Employee Name");
        TempEmailItem.AddAttachment(InStream, StrSubstNo('%1,%2,%3.ics', LeaveApplication.TableCaption, LeaveApplication."Application No", LeaveApplication."Employee No"));
        TempEmailItem."Send to" := RecipientEmail;
        TempEmailItem.SetBodyText(GetBody(LeaveApplication));
    end;

    local procedure GenerateICS(Cancel: Boolean; LeaveApplication: Record "Leave Application") ICS: Text
    var
        Location: Text;
        Summary: Text;
        Status: Text;
        Method: Text;
        Description: Text;
        Body: Text;
    begin
        Body := '';
        Location := GetLocation();
        Summary := StrSubstNo('%1 LEAVE :%2', LeaveApplication."Leave Code", LeaveApplication."Employee Name");
        if Cancel then begin
            Method := 'CANCEL';
            Status := 'CANCELLED';
        end else begin
            Method := 'REQUEST';
            Status := 'CONFIRMED';
        end;
        Description := GetDescription(LeaveApplication);
        Body := 'BEGIN:VCALENDAR' +
          'VERSION:2.0' +
          'PRODID:-' + ProdIDTxt +
          'METHOD:' + Method +
          'BEGIN:VEVENT' +
          'UID:' + DelChr(LeaveApplication."User ID", '<>', '{}') +
          'ORGANIZER:' + GetOrganizer +
          'LOCATION:' + '' +
          'DTSTART;TZID=E. Africa Standard Time:' + GetStartDate(LeaveApplication) +
          'DTEND;TZID=E. Africa Standard Time:' + GetEndDate(LeaveApplication) +
          'SUMMARY:' + Summary +
          'DESCRIPTION:' + Description +
          'X-ALT-DESC;FMTTYPE=' + GetHtmlDescription(Description) +
          'SEQUENCE:' + Format(LeaveApplication."Application No") +
          'STATUS:' + Status +
          'END:VEVENT' +
          'END:VCALENDAR';
        ICS := Body;
    end;

    local procedure GetLocation(): Text
    var
        CompanyInfo: Record "Company Information";
    begin
        if CompanyInfo.get() then begin
            exit(StrSubstNo('%1, %2, %3', CompanyInfo.Address, CompanyInfo.City, CompanyInfo."Country/Region Code"));
        end;
    end;

    local procedure GetOrganizer(): Text
    begin
        if HumanResourceSetup.Get() then
            exit(HumanResourceSetup."HR E-Mail");
    end;

    local procedure GetHtmlDescription(Description: Text) HtmlAppointDescription: Text
    var
        Regex: Codeunit Regex;
    begin
        HtmlAppointDescription := Regex.Replace(Description, '\\r', '');
        HtmlAppointDescription := Regex.Replace(HtmlAppointDescription, '\\n', '<br>');
        HtmlAppointDescription := 'text/html:<html><body>' + HtmlAppointDescription + '</html></body>';
    end;

    local procedure GetBody(var LeaveApplication: Record "Leave Application") Bodytext: Text
    var
        Employee: Record Employee;
        EmployeeMail: Text;
        Recepients: list of [Text];
        Outs: OutStream;
        Parameters: Text;
        RecRef: RecordRef;
        EmailItem: Record "Email Item";
        Subject: Text;
        FRef: FieldRef;
        TempBlob: Codeunit "Temp Blob";
        Ins: InStream;
        Body: Text;
    begin
        TempBlob.CreateOutStream(Outs);
        RecRef.Open(Database::"Leave Application");
        FRef := RecRef.Field(2);
        Fref.SetRange(LeaveApplication."Application No");
        Report.Saveas(Report::"Leave Approval  Notification", '', ReportFormat::Html, Outs, RecRef);
        TempBlob.CreateInStream(Ins);
        Ins.ReadText(Body);
        Bodytext := Body;
    end;

    local procedure GetDescription(var LeaveApplication: Record "Leave Application") AppointmentDescription: Text
    var
        AppointmentFormat: Text;
        Application: Text;
        Emp: Text;
        LeaveCode: Text;
        StartDat: Text;
        EndDate: Text;
        NoOfDays: Text;
    begin
        Application := 'Application No: ' + LeaveApplication."Application No";
        Emp := 'Employee: ' + LeaveApplication."Employee Name";
        LeaveCode := 'Leave Code: ' + LeaveApplication."Leave Code";
        StartDat := 'Start Date: ' + format(LeaveApplication."Start Date", 0, 4);
        EndDate := 'End Date: ' + format(LeaveApplication."End Date", 0, 4);
        NoOfDays := 'No of Days: ' + format(LeaveApplication."Days Applied");
        AppointmentFormat := Application + '\n\n';
        AppointmentFormat += Emp + '\n\n';
        AppointmentFormat += LeaveCode + '\n\n';
        AppointmentFormat += StartDat + '\n\n';
        AppointmentFormat += EndDate + '\n\n';
        AppointmentFormat += NoOfDays;
        AppointmentDescription := AppointmentFormat;
    end;

    local procedure GetStartDate(var LeaveApplication: Record "Leave Application") StartDateTime: Text
    var
        StartDate: Date;
        StartTime: Time;
    begin
        StartDate := LeaveApplication."Start Date";
        Evaluate(StartTime, '08:00');
        StartDateTime := Format(CreateDateTime(StartDate, StartTime), 0, DateTimeFormatTxt);
    end;

    local procedure GetEndDate(var LeaveApplication: Record "Leave Application") EndDateTime: Text
    var
        StartDate: Date;
        EndTime: Time;
        Duration: Decimal;
        Days: Integer;
    begin
        Duration := LeaveApplication."Days Applied";
        StartDate := LeaveApplication."Start Date";
        Evaluate(EndTime, '17:00');
        EndDateTime := Format(CreateDateTime(LeaveApplication."End Date", EndTime), 0, DateTimeFormatTxt);
    end;


    var
        Employee: Record Employee;
        HumanResourceSetup: Record "Human Resources Setup";
        NoLeaveSelectedErr: Label 'There is no applicable leave application for this action';
        SendToCalendarTelemetryTxt: Label 'Sending Employee Leave Application to calendar.', Locked = true;
        DateTimeFormatTxt: Label '<Year4><Month,2><Day,2>T<Hours24,2><Minutes,2><Seconds,2>', Locked = true;
        ProdIDTxt: Label '//Microsoft Corporation//Dynamics 365//EN', Locked = true;
}

