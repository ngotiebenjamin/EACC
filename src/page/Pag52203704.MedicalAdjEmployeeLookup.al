page 52203704 "Medical Adj. Employee Lookup"
{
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
                    Applicationarea = all;
                }
                field("First Name"; Rec."First Name")
                {
                    Applicationarea = all;
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    Applicationarea = all;
                }
                field("Last Name"; Rec."Last Name")
                {
                    Applicationarea = all;
                }
                field(Initials; Rec.Initials)
                {
                    Applicationarea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Applicationarea = all;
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
                    LeaveAdjustmentsLine.Amount := Daiz;
                    LeaveAdjustmentsLine.Insert;
                until Employee.Next = 0;
                Window.Close;
            end;
        end;
    end;

    var
        LeaveAdjustmentsLine: Record "Medical Adjustment Line";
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

