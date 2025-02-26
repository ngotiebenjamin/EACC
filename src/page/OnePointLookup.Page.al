page 52203747 "One Point Lookup"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Appraisal Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Appraisal No"; Rec."Appraisal No")
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Level/Grade"; Rec."Level/Grade")
                {
                    Applicationarea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Applicationarea = all;
                }
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                    Applicationarea = all;
                }
                field("Overall Score"; Rec."Overall Score")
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
            AppraisalHeader.Reset();
            CurrPage.SetSelectionFilter(AppraisalHeader);
            if AppraisalHeader.FindFirst() then begin
                Window.Open('Copying Employee Info. \Employee #1#');
                repeat
                    Window.Update(1, AppraisalHeader."Employee Name");
                    OnePointLines.Init;
                    OnePointLines."No." := AdjNo;
                    OnePointLines."Employee No." := AppraisalHeader."Employee No";
                    OnePointLines."Processed Date" := 0D;
                    OnePointLines."Employee Name" := AppraisalHeader."Employee Name";
                    Employee.Get(AppraisalHeader."Employee No");
                    OnePointLines."Current Garde" := Employee.Grade + '.' + Employee.Pointer;
                    OnePointLines."New Grade" := Employee.Grade;
                    OnePointLines."New Pointer" := IanSoftFactory.IanGetNextPointerToMove(Employee.Grade, Employee.Pointer, 1);
                    OnePointLines."Expected New Grade" := OnePointLines."New Grade" + '.' + OnePointLines."New Pointer";
                    OnePointLines.Insert;
                until AppraisalHeader.Next = 0;
                Window.Close;
            end;
        end;
    end;

    var
        OnePointLines: Record "One Point Lines";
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

