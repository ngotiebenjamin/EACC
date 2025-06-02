page 52203643 "Interviewing Committee Members"
{
    PageType = listPart;
    Applicationarea = all;
    Caption = 'Committee Members';
    SourceTable = "Interviewing Members";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Interview No"; Rec."Interview No")
                {
                    Applicationarea = all;
                }
                field("Commitee No"; Rec."Commitee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field(Designation; Rec.Designation)
                {
                    Applicationarea = all;
                    Caption = 'Designation';
                }
                field(Role; Rec.Role)
                {
                    Applicationarea = all;
                    Caption = 'Role';
                }
                field(Status; Rec.Status)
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
            action("Applicant Entries")
            {
                Image = Entries;
                ApplicationArea = all;
                RunObject = Page "Member Entries Overall";
                RunPageLink = "Interview No" = FIELD("Interview No"),
                              "Member No" = FIELD("Commitee No");
            }
            
        }
    }
}

