table 52203611 "Leave Plan Lines"
{

    fields
    {
        field(2; "Plan No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Employee Code."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Leave Code"; Code[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "Leave Types";

            trigger OnValidate()
            var
                LeaveBalance: Decimal;
                PlannedDays: Decimal;
            begin
                if "Leave Code" <> '' then begin
                    if LeaveTypes.Get("Leave Code") then
                        "Leave Type Description" := LeaveTypes.Description;
                    LeavePlan.Get("Plan No.");
                    LeaveBalance := IanSoftFactory.IanGetLeaveBalance("Employee Code.", "Leave Code", LeavePlan."Leave Calender Code");
                    PlannedDays := IanGetPreviouslyPlannedLeaveDays(Rec."Plan No.", Rec."Employee Code.", "Leave Code");
                    "Leave Balance" := LeaveBalance - PlannedDays;
                    if "Leave Balance" <= 0 then
                        Error('Leave Balance is %1', "Leave Balance");
                end;
            end;
        }
        field(5; "Leave Type Description"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Leave Balance"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Start Date"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if xRec."Start Date" <> Rec."Start Date" then begin
                    if "Start Date" = 0D then begin
                        "End Date" := 0D;
                        Days := 0;
                        "Weekend Days" := 0;
                        Holidays := 0;
                        "Days Planned" := 0;
                        exit;
                    end;
                end;

                if "Start Date" <= Today then
                    Error('Please Use a future Date for Applications');
                if Rec."Start Date" <> xRec."Start Date" then
                    "End Date" := 0D;
                if (("Start Date" > "End Date") and ("End Date" <> 0D)) then begin
                    Error('Start Date Cannot be After End Date');
                end;

                if (("Start Date" <> 0D) and ("End Date" <> 0D)) then
                    "Total No Of Days" := "End Date" - "Start Date";
                Holidays := 0;

                if "Start Date" <> 0D then begin
                    LeavePlanLines.Reset();
                    LeavePlanLines.SetRange("Employee Code.", Rec."Employee Code.");
                    LeavePlanLines.SetRange("Plan No.", Rec."Plan No.");
                    LeavePlanLines.SetFilter("End Date", '>%1', Rec."Start Date");
                    LeavePlanLines.SetFilter("Line No", '<>%1', Rec."Line No");
                    if LeavePlanLines.FindFirst() then
                        Error('You have already planned for this period (%1)', LeavePlanLines.GetFilters);
                end;
            end;
        }
        field(8; "End Date"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                TempDate: Date;
            begin
                if "End Date" = 0D then
                    exit;

                TestField("Start Date");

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
                    else if ((Date."Period Name" = 'Saturday') and (LeaveTypes."Inclusive of Saturday" = false)) then begin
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
                end;
                "Days Planned" := "Total No Of Days" - Holidays - Weekends;
                if "Days Planned" > "Leave Balance" then
                    Error('Leave Days cannot be more than %1', "Leave Balance");
            end;
        }
        field(9; "Days Planned"; Decimal)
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
            end;
        }
        field(10; Holidays; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(11; "Weekend Days"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(12; "Total No Of Days"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(13; Days; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(14; "Line No"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(15; "Global Dimension 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(16; "Leave Calender"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(17; Status; Option)
        {
            CalcFormula = Lookup("Leave Plan".Status WHERE("Plan No." = FIELD("Plan No.")));
            FieldClass = FlowField;
            OptionCaption = 'Open,Pending Approval,Approved,Rejected,Taken';
            OptionMembers = Open,"Pending Approval",Approved,Rejected,Taken;
        }
        field(18; "Employee Name"; Text[100])
        {
            CalcFormula = Lookup("Leave Plan"."Employee Name" WHERE("Plan No." = FIELD("Plan No.")));
            FieldClass = FlowField;
        }
        field(19; Applied; Boolean)
        {
         
        }
        field(20;"Leave Application No"; Code[20])
        {
           
        }
    }

    keys
    {
        key(Key1; "Plan No.", "Employee Code.", "Line No", "Global Dimension 1 Code", "Leave Calender")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin

        LeavePlanLines.Reset();
        LeavePlanLines.SetRange("Plan No.", Rec."Plan No.");
        if LeavePlanLines.FindLast then
            Rec."Line No" := LeavePlanLines."Line No" + 1;

        LeaveTypes.Reset();
        LeaveTypes.SetRange("Is Annual Leave", true);
        if LeaveTypes.FindFirst() then
            "Leave Code" := LeaveTypes.Code
        else
            Error('No Leave type marked as annual was found');

        Validate("Leave Code");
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
        IanSoftFactory: Codeunit IanSoftFactory;
        LeavePlan: Record "Leave Plan";
        LeavePlanLines: Record "Leave Plan Lines";

    local procedure IanGetPreviouslyPlannedLeaveDays(PlanNo: Code[30]; EmployeeCode: Code[40]; LeaveCode: Code[50]): Decimal
    var
        LeavePlanLines: Record "Leave Plan Lines";
    begin
        LeavePlanLines.Reset();
        LeavePlanLines.SetRange("Plan No.", PlanNo);
        LeavePlanLines.SetRange("Leave Code", LeaveCode);
        LeavePlanLines.SetRange("Employee Code.", EmployeeCode);
        if LeavePlanLines.FindSet then begin
            LeavePlanLines.CalcSums("Days Planned");
            exit(LeavePlanLines."Days Planned");
        end;
    end;
}

