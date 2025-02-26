page 52203918 "Overtime Matrix"
{
    ApplicationArea = All;
    Caption = 'Overtime Matrix';
    PageType = ListPart;
    SourceTable = "Overtime Buffer";
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    RefreshOnActivate = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Employee No."; Rec."Employee No.")
                {
                    ToolTip = 'Specifies the value of the Employee No. field.', Comment = '%';
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ToolTip = 'Specifies the value of the Employee Name field.', Comment = '%';
                }
                field("Overtime Hours"; Rec."Overtime Hours")
                {
                    ToolTip = 'Specifies the value of the Overtime Hours field.', Comment = '%';
                    trigger OnDrillDown()
                    begin
                        DrillDownOvertimeHours;
                    end;
                }
            }
        }
    }

    procedure DrillDownOvertimeHours()
    var
        OvertimeHours: Decimal;
        OvertimeLine: Record "Overtime Lines";
    begin
        OvertimeLine.Reset();
        OvertimeLine.SetRange("Employee No", Rec."Employee No.");
        OvertimeLine.SetFilter(Date, '%1',Rec."Overtime Date Filter");
        Page.Run(page::"Overtime Details",OvertimeLine);
    end;

    procedure LoadMatrix(EmployeeNo: Code[20])
    var
      i: Integer;
    begin
        if EmployeeNo <> '' then begin
            Rec.Reset();
            Rec.SetRange("Employee No.", EmployeeNo);
        end;
    end;
}
