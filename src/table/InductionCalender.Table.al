table 52203558 "Induction Calender"
{

    fields
    {
        field(1; "Calender Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Calender Description"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(4; "End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(5; "Period Sequence"; DateFormula)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if Format("Period Sequence") <> '' then begin
                    InductionCalnderLines.Reset();
                    InductionCalnderLines.SetRange("Calender Code", Rec."Calender Code");
                    if InductionCalnderLines.FindSet then
                        InductionCalnderLines.DeleteAll;

                    CurrentDate := "Start Date";
                    FinalDate := "End Date";
                    while CurrentDate <= FinalDate do begin
                        InductionCalnderLines.Init;
                        InductionCalnderLines."Calender Code" := Rec."Calender Code";
                        InductionCalnderLines."Start Date" := CurrentDate;
                        if Evaluate(EndDateFormula, Format("Period Sequence") + '-1D') then
                            InductionCalnderLines."End Date" := CalcDate(EndDateFormula, CurrentDate);
                        InductionCalnderLines.Status := InductionCalnderLines.Status::New;
                        InductionCalnderLines.Insert;
                        CurrentDate := CalcDate("Period Sequence", CurrentDate);
                    end;
                end;
            end;
        }
        field(6; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(7; "Created On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(8; "Last Modified On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(9; "Last Modified By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Calender Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        InductionCalnderLines: Record "Induction Calender Lines";
        FinalDate: Date;
        CurrentDate: Date;
        EndDateFormula: DateFormula;
}

