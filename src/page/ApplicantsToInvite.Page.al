page 52203434 "Applicants To Invite"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Applicants To Invite For Int.";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Job Application No"; Rec."Job Application No")
                {
                    Editable = false;
                    Applicationarea = all;
                }
                field("Applicant Name"; Rec."Applicant Name")
                {
                    Editable = false;
                    Applicationarea = all;
                }
                field("Email Address"; Rec."Email Address")
                {
                    Editable = false;
                    Applicationarea = all;
                }
                field("Phone No"; Rec."Phone No")
                {
                    Editable = false;
                    Applicationarea = all;
                }
                field("ID Number"; Rec."ID Number")
                {
                    Editable = false;
                    Applicationarea = all;
                }
                field("Interview Date";Rec."Interview Date")
                {
                    Applicationarea = all;
                }
                field("From Time"; Rec."From Time")
                {
                    Applicationarea = all;
                }
                field("To Time"; Rec."To Time")
                {
                    Applicationarea = all;
                }
                field("Invitation Status";Rec."Invitation Status")
                {
                    Applicationarea = all;
                }
                field("Interview Score";Rec."Interview Score")
                {
                    Applicationarea = all;
                }
                field("Interview Status"; Rec."Interview Status")
                {
                    Applicationarea = all;
                }
                field(Recommended;Rec.Recommended)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }
}

