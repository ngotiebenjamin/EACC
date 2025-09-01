page 52203659 "Job Application List"
{
    CardPageID = "Job Application Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Job Applications";
    //SourceTableView = sorting("No.") order(descending) WHERE("Job Application status" = filter(Application|Submited));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    Applicationarea = all;
                }
                field("Full Name"; Rec.FullName())
                {
                    Applicationarea = all;
                }
                field("Requisition No"; Rec."Requisition No")
                {
                    Applicationarea = all;
                }
                field("Reference No"; Rec."Reference No")
                {
                    Applicationarea = all;
                }
                field(Position;Rec.Position)
                {
                    Applicationarea = all;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Applicationarea = all;
                }
                field("E-Mail";Rec."E-Mail")
                {
                    Applicationarea = all;
                }
                
                field("Profile No"; Rec."Profile No")
                {
                    Applicationarea = all;
                }
                field("Job Application status"; Rec."Job Application status")
                {
                    Applicationarea = all;
                }
                field(Qualifications; Rec.QualificationDetails)
                {
                    Visible = false;
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
      
    }

   
}

