page 52203503 "Disciplinary case subforms"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Disciplinary Case Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No"; Rec."Employee No")
                {
                    Editable = NewStageEditable;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Editable = false;
                }
                field("Offence Category"; Rec."Offence Category")
                {
                    Editable = NewStageEditable;
                }
                field("Offence Category Description"; Rec."Offence Category Description")
                {
                    Editable = false;
                }
                field("Offence Code"; Rec."Offence Code")
                {
                    Editable = NewStageEditable;
                }
                field("Offence Description"; Rec."Offence Description")
                {
                    Editable = false;
                }
                field("Date of offence"; Rec."Date of offence")
                {
                    Editable = NewStageEditable;
                }
                field("Commitee Decision"; Rec."Commitee Decision")
                {
                    Editable = ReportedStageEditable;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin

        IanControlAppearance();
    end;

    trigger OnAfterGetRecord()
    begin

        IanControlAppearance();
    end;

    trigger OnOpenPage()
    begin

        IanControlAppearance();
    end;

    var
        DisciplinaryCaseHeader: Record "Disciplinary Case Header";
        ReportedStageEditable: Boolean;
        NewStageEditable: Boolean;

    local procedure IanControlAppearance()
    begin
        if DisciplinaryCaseHeader.Get(Rec."Disciplinary No") then begin
            if DisciplinaryCaseHeader.Status in [DisciplinaryCaseHeader.Status::Reported] then
                ReportedStageEditable := true
            else
                ReportedStageEditable := false;

            if DisciplinaryCaseHeader.Status in [DisciplinaryCaseHeader.Status::New] then
                NewStageEditable := true
            else
                NewStageEditable := false;
        end;
    end;
}

