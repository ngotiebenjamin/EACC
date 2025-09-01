page 52203650 "Job Applicant Job Req Analysis"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Hr Job App  Req Analysis";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Job Applicant No"; Rec."Job Applicant No")
                {
                    Applicationarea = all;
                }
                field("Profile No"; Rec."Profile No")
                {
                    Editable = false;
                }
                field(Requirement; rec.Requirement)
                {
                    Editable = false;
                }
                field("Requirement Specification"; Rec."Requirement Specification")
                {
                    Editable = false;
                }
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field(Score; rec.Score)
                {
                    Applicationarea = all;
                }
                field(Met; rec.Met)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Rec.SetFilter("Requirement Specification", '<>%1', '');
    end;
}

