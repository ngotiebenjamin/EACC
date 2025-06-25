page 52203652 "Job Applicant Profile"
{
    CardPageID = "Job Applicant Profile Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Job Applicant Profiles";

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
                field(EmployeeNo; rec.EmployeeNo)
                {
                    Applicationarea = all;
                }
                field(PortalId; Rec.PortalId)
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
            
        }
    }
    var
    "Sample Text":Text;
}

