page 52203645 "Interview Member Entries"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Interview Member Entries";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Interview No"; Rec."Interview No")
                {
                    Visible = false;
                }
                field("Applicant No"; Rec."Application No")
                {
                    Visible = false;
                }
                field("Profile No"; Rec."Profile No")
                {
                    Visible = false;
                }
                field("Member No"; Rec."Member No")
                {
                    Visible = false;
                }
                field("Member Name"; Rec."Member Name")
                {
                    Applicationarea = all;
                }
                field("Applicant Name"; Rec."Applicant Name")
                {
                    Applicationarea = all;
                }
                field("Position Description"; Rec."Position Description")
                {
                    Applicationarea = all;
                }
                field(Question; Rec.Question)
                {
                    Applicationarea = all;
                }
                field(Rating; Rec.Rating)
                {
                    Applicationarea = all;
                    Visible =false;
                }
                field(Score; Rec.Score)
                {
                    Applicationarea = all;
                }
                field("Maximum Score"; Rec."Maximum Score")
                {
                    Applicationarea = all;
                }
                field("Overall Comments"; Rec."Overall Comments")
                {
                    Applicationarea = all;
                    //ShowCaption = false;
                   // Visible = false;
                }
                field("Line No";Rec."Line No")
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

