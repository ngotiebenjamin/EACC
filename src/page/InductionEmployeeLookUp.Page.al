page 52203632 "Induction Employee LookUp"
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
                field("Job Description"; Rec."Job Description")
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
                    EmployeeInductionLines.Init;
                    EmployeeInductionLines."Schedule No" := AdjNo;
                    EmployeeInductionLines."Employee No" := Employee."No.";
                    EmployeeInductionLines."Employee Name" := Employee."Full Name";
                    EmployeeInductionLines."Global Dimension 1 Code" := Employee."Global Dimension 1 Code";
                    EmployeeInductionLines."Global Dimension 2 Code" := Employee."Global Dimension 2 Code";
                    EmployeeInductionLines."Global Dimension 3 Code" := Employee."Global Dimension 3 Code";
                    EmployeeInductionLines."Job Code" := Employee."Job Title";
                    EmployeeInductionLines."Job Description" := Employee."Job Description";
                    EmployeeInductionLines.Insert;
                until Employee.Next = 0;
                Window.Close;
            end;
        end;
    end;

    var
        EmployeeInductionLines: Record "Induction Schedule Lines";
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

