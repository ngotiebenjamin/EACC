page 52203860 "Succession Calendar Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Succession Calender";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = IsPageEditable;
                field("Calender Code"; Rec."Calender Code")
                {
                    Applicationarea = all;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Applicationarea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    Applicationarea = all;
                }
                field("Current Period"; Rec."Current Period")
                {
                    Applicationarea = all;
                }
                field(Closed; Rec.Closed)
                {
                    Applicationarea = all;
                }
                field("Opened by"; Rec."Opened by")
                {
                    Applicationarea = all;
                }
                field("Opened On"; Rec."Opened On")
                {
                    Applicationarea = all;
                }
                field("Closed On"; Rec."Closed On")
                {
                    Applicationarea = all;
                }
                field("Closed By"; Rec."Closed By")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetControlAppearance;
    end;

    trigger OnOpenPage()
    begin
        SetControlAppearance;
    end;

    var
        StatusEditable: Boolean;
        HrTrainingManagement: Codeunit "Hr Training Management";
        IsPageEditable: Boolean;

    local procedure SetControlAppearance()
    begin
        if Rec.Closed then
            IsPageEditable := false
        else
            IsPageEditable := true;
    end;
}

