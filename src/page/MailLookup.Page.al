page 52203703 "Mail Lookup"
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
                field("Full Name"; Rec."Full Name")
                {
                    Applicationarea = all;
                }
                field("Department Name"; Rec."Department Name")
                {
                    Applicationarea = all;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Applicationarea = all;
                }
                field("Long Term"; Rec."Long Term")
                {
                    Applicationarea = all;
                }
                field("Type of Employee"; Rec."Type of Employee")
                {
                    Applicationarea = all;
                }
                field(Status; rec.Status)
                {
                    Applicationarea = all;
                }
                field("Probation Status"; Rec."Probation Status")
                {
                    Applicationarea = all;
                }
                field("Employment Date"; Rec."Employment Date")
                {
                    Applicationarea = all;
                }
                field("End of Probation Period"; Rec."End of Probation Period")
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
                    Window.Update(1, Employee."Full Name");
                    OnePointLines.Init;
                    OnePointLines."Header No" := AdjNo;
                    OnePointLines."Employee No" := Employee."No.";
                    OnePointLines."Full Name" := Employee."Full Name";
                    OnePointLines."First Name" := Employee."First Name";
                    OnePointLines."Company E-Mail" := Employee."Company E-Mail";
                    OnePointLines.Insert;
                until Employee.Next = 0;
                Window.Close;
            end;
        end;
    end;

    var
        OnePointLines: Record "Mail Lines";
        Employee: Record Employee;
        Window: Dialog;
        AdjNo: Code[20];
        Daiz: Integer;
        AppraisalHeader: Record "Appraisal Header";
        IanSoftFactory: Codeunit IanSoftFactory;

    procedure InitializePaarams(Adj: Code[20]; Dayss: Integer)
    begin
        AdjNo := Adj;
        Daiz := Dayss;
    end;
}

