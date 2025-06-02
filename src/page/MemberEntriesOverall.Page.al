page 52203709 "Member Entries Overall"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Member Applicant Entries";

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
                field("Member No"; Rec."Member No")
                {
                    Applicationarea = all;
                }
                field("Member Name";Rec."Member Name")
                {
                    Applicationarea = all;
                }
                field("Applicant No"; Rec."Application No")
                {
                    Applicationarea = all;
                }
                field("Applicant Name"; Rec."Applicant Name")
                {
                    Applicationarea = all;
                }
                field("Profile No"; Rec."Profile No")
                {
                    Applicationarea = all;
                }
                field("Total Score"; Rec."Total Score")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Applicant Entries")
            {
                Image = Entries;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Interview Member Entries";
                RunPageLink = "Interview No" = FIELD("Interview No"),
                              "Member No" = FIELD("Member No"),
                              "Application No" = FIELD("Application No");
            }
            action("Overall-Comments")
            {
                Image = StepInto;
                RunObject = Page "Interview Overall Comments";
                RunPageLink = "Application No" = FIELD("Application No"),
                              "Member No" = FIELD("Member No");
            }
        }
    }
}

