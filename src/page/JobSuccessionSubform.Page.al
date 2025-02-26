page 52203664 "Job Succession Subform"
{
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Job Succession Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No"; Rec."Employee No")
                {
                    Editable = false;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Editable = false;
                }
                field("Has Grade"; Rec."Has Grade")
                {
                    Editable = false;
                }
                field("Has Qualifications"; Rec."Has Qualifications")
                {
                    Editable = false;
                }
                field("Reporting To Position"; Rec."Reporting To Position")
                {
                    Editable = false;
                }
                field("Service Period Attained"; Rec."Service Period Attained")
                {
                    Editable = false;
                }
                field("Perfomance Rating Attained"; Rec."Perfomance Rating Attained")
                {
                    Editable = false;
                }
                field("Has Running Disciplinary"; Rec."Has Running Disciplinary")
                {
                    Editable = false;
                }
                field("Raised Resignation"; Rec."Raised Resignation")
                {
                    Editable = false;
                }
                field(Marks; Rec.Marks)
                {
                    Editable = false;
                }
                field(Recomendation; Rec.Recomendation)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Send Acceptance Entries")
            {
                Image = Start;
                ApplicationArea = all;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to initialize evaluation for the selected employees?') then
                        exit;
                    HrSuccessionPlanning.IanGenerateSuccessionAcceptanceEntries(Rec);
                    Message('Done');
                end;
            }
            action("Generate Suitability Interview")
            {
                Image = GetSourceDoc;
                ApplicationArea = all;
            }
        }
    }

    var
        JobSuccessionLines: Record "Job Succession Lines";
        HrSuccessionPlanning: Codeunit "Hr Succession Planning";
}

