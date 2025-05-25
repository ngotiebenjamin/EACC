page 52203837 "Shortlisting Committee Members"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Shortlisting Members";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("ShortList No"; Rec."ShortList No")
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
                field(Designation;Rec.Designation)
                {
                    Applicationarea = all;
                }
                field(Role;Rec.Role)
                {
                    Applicationarea = all;
                }
                field("Invite Status"; Rec."Invite Status")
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
                RunObject = Page "Shortlist Member Entries";
                RunPageLink = "Member No" = FIELD("Commitee No"),
                              "Shortlist No" = FIELD("ShortList No");
            }
            action("Send Reminder")
            {
                Image = SendMail;
                ApplicationArea = all;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to send reminder') then
                        exit;

                    IanSoftFactory.IanSendRecruitmentReminder(Rec."Commitee No");
                    Message('Done');
                end;
            }
        }
    }

    var
        IanSoftFactory: Codeunit IanSoftFactory;
}

