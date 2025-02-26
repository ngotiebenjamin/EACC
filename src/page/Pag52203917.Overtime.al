page 52203917 Overtime
{
    ApplicationArea = All;
    Caption = 'Overtime';
    PageType = ListPlus;

    layout
    {
        area(Content)
        {
            group(Filters)
            {
                Caption = 'Filters';
                field("Over time Date"; OvertimeDate)
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        ValidateDateFilter(Format(OvertimeDate));
                    end;
                }
                field(EmployeeNo; EmployeeNo)
                {
                    ApplicationArea = All;
                    TableRelation = Employee."No." where(Status = const(Active));
                    trigger OnValidate()
                    begin
                        EmpFilterOnAfterValidate();
                    end;
                }
            }
            part(MatrixForm; "Overtime Matrix")
            {
                ApplicationArea = All;
            }
        }
    }
    trigger OnOpenPage()
    begin
        validateEmployees();
    end;

    protected var
        OvertimeDate: Date;
        EndDate: Date;
        EmployeeNo: Code[20];
        DateFilter: Text[30];
        InternalDateFilter: Text[30];
        OvertimeBuff: Record "Overtime Buffer";

    procedure ValidateEmployees()
    var
        Emp: Record Employee;
        Buffer: Record "Overtime Buffer";
    begin
        Emp.Reset();
        Emp.SetFilter("No.", '<>%1', '');
        Emp.SetFilter(Status, '=%1', Emp.Status::Active);
        if Emp.findset() then begin
            repeat
                if not EmployeeExists(Emp."No.") then begin
                    Buffer.init();
                    Buffer."Employee No." := Emp."No.";
                    Buffer."Employee Name" := Emp.FullName();
                    Buffer.Insert();
                end;
            until Emp.next() = 0;
        end;
    end;

    procedure EmployeeExists(EmployeeNo: Code[20]): Boolean
    var
        Buffer: Record "Overtime Buffer";
    begin
        Buffer.Reset();
        Buffer.SetRange("Employee No.", EmployeeNo);
        if Buffer.FindFirst() then
            exit(true);
        exit(false);
    end;

    protected procedure ValidateDateFilter(NewDateFilter: Text[30])
    var
        FilterTokens: Codeunit "Filter Tokens";
    begin
        FilterTokens.MakeDateFilter(NewDateFilter);
        OvertimeBuff.SetFilter("Overtime Date Filter", NewDateFilter);
        DateFilter := CopyStr(OvertimeBuff.GetFilter("Overtime Date Filter"), 1, MaxStrLen(DateFilter));
        InternalDateFilter := NewDateFilter;
    end;

    local procedure EmpFilterOnAfterValidate()
    begin
        OvertimeBuff.SetFilter("Employee No.", EmployeeNo);
        UpdateMatrixSubform();
    end;

    protected procedure UpdateMatrixSubform()
    begin
        CurrPage.MatrixForm.PAGE.LoadMatrix(EmployeeNo);
        CurrPage.Update();
    end;
}
