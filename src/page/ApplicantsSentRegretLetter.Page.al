page 52203433 "Applicants Sent Regret Letter"
{
    CardPageID = "Job Application Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Job Applications";
    SourceTableView = WHERE("Job Application status" = CONST("Regret Letter"));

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
                field("First Name"; Rec."First Name")
                {
                    Applicationarea = all;
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    Applicationarea = all;
                }
                field("Last Name"; Rec."Last Name")
                {
                    Applicationarea = all;
                }
                field("Full Name"; Rec."Full Name")
                {
                    Applicationarea = all;
                }
                field("Requisition No"; Rec."Requisition No")
                {
                    Applicationarea = all;
                }
                field("Job Description"; Rec."Job Description")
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

