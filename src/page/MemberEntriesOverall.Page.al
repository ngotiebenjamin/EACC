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
                field("Applicant No"; Rec."Applicant No")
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
                              "Applicant No" = FIELD("Applicant No");
            }
            action("Overall-Comments")
            {
                Image = StepInto;
                RunObject = Page "Interview Overall Comments";
                RunPageLink = "Applicant No" = FIELD("Applicant No"),
                              "Member No" = FIELD("Member No");
            }
        }
    }
}

