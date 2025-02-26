page 52203671 "Leave Adj. Employee Lookup"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = Employee;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = all;
                }
                field("First Name"; Rec."First Name")
                {
                    ApplicationArea = all;
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    ApplicationArea = all;
                }
                field("Last Name"; Rec."Last Name")
                {
                    ApplicationArea = all;
                }
                field(Initials; Rec.Initials)
                {
                    ApplicationArea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if CloseAction in [ACTION::OK, ACTION::LookupOK] then begin
            Employee.Reset();
            CurrPage.SetSelectionFilter(Employee);
            if Employee.FindFirst() then begin
                Window.Open('Copying Employee Info. \Employee #1#');
                repeat
                    Window.Update(1, Employee.FullName);
                    LeaveAdjustmentsLine.Init;
                    LeaveAdjustmentsLine."No." := AdjNo;
                    LeaveAdjustmentsLine."Employee No." := Employee."No.";
                    LeaveAdjustmentsLine."Processed Date" := 0D;
                    LeaveAdjustmentsLine."Employee Name" := Employee.FullName;
                    LeaveAdjustmentsLine."Adjustment Days" := Daiz;
                    LeaveAdjustmentsLine.Insert;
                until Employee.Next = 0;
                Window.Close;
            end;
        end;
    end;

    var
        LeaveAdjustmentsLine: Record "Leave Adjustment Line";
        Employee: Record Employee;
        Window: Dialog;
        AdjNo: Code[20];
        Daiz: Integer;

    procedure InitializePaarams(Adj: Code[20]; Dayss: Integer)
    begin
        AdjNo := Adj;
        Daiz := Dayss;
    end;
}

