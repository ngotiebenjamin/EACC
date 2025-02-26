table 52203691 "ShortListing Committee"
{

    fields
    {
        field(1; No; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Requisition No"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "Job Requisition"."Requisition No";

            trigger OnValidate()
            begin
                if JobRequisition.Get("Requisition No") then begin
                    "Job Code" := JobRequisition."Job Id";
                    "Job Description" := JobRequisition."Job Description";
                    "Requisition Purpose" := JobRequisition."Reasons For Requisition";
                end;
            end;
        }
        field(3; "Job Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Job Description"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Created On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(7; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Requisition Purpose"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(9; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Closed';
            OptionMembers = New,Closed;
        }
        field(10; "Pass Mark"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(11; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(12; "ShortList Period"; Integer)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                TheDayToday := "Start Date";
                while (DaysCounted <= "ShortList Period") do begin
                    if Date.Get(Date."Period Type"::Date, TheDayToday) then begin
                        if (((Date."Period Name" = 'Sunday') or ((Date."Period Name" = 'Saturday')))) then
                            Weekends += 1
                        else
                            DaysCounted += 1;
                    end;
                    TheDayToday := CalcDate('1D', TheDayToday);
                end;



                TheDayToday := "Start Date";
                while (TheDayToday <= CalcDate(Format("ShortList Period" + Weekends) + 'D', "Start Date")) do begin
                    NonWorkingDaysDates.Reset();
                    NonWorkingDaysDates.SetRange(Date, TheDayToday);
                    if NonWorkingDaysDates.FindFirst() then
                        if Date.Get(Date."Period Type"::Date, TheDayToday) then begin
                            if ((not (Date."Period Name" = 'Sunday') or (not (Date."Period Name" = 'Saturday')))) then
                                Holidays += 1;
                        end;
                    TheDayToday := CalcDate('1D', TheDayToday);
                end;


                EndDate := CalcDate(Format((Weekends + "ShortList Period" + Holidays) - 1) + 'D', "Start Date");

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
                if Date.Get(Date."Period Type"::Date, "End Date") then begin
                    if (Date."Period Name" = 'Sunday') then
                        "End Date" := CalcDate('+1D', "End Date");
                    if (Date."Period Name" = 'Saturday') then
                        "End Date" := CalcDate('+2D', "End Date");
                    if (Date."Period Name" = 'Friday') then
                        "End Date" := CalcDate('+3D', "End Date");
                end;


                if IsReturnDateHoliday("End Date") then begin
                    if Date.Get(Date."Period Type"::Date, "End Date") then
                        if Date."Period Name" = 'Monday' then
                            Holidays += 1;
                    "End Date" := CalcDate('+1D', "End Date");
                end;
            end;
        }
        field(13; "End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; No)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if No = '' then begin
            HumanResourcesSetup.Get;
            HumanResourcesSetup.TestField("Shortlist  Nos.");
            No := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Shortlist  Nos.", Today, true);
        end;
    end;

    var
        JobRequisition: Record "Job Requisition";
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        DaysCounted: Integer;
        Date: Record Date;
        TheDayToday: Date;
        Weekends: Integer;
        NonWorkingDaysDates: Record "Non Working Days & Dates";
        Holidays: Integer;
        EndDate: Date;
        TheCurrentDate: Date;
        NewHolidays: Integer;
        NewWeekends: Integer;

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

