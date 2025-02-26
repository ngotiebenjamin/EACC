page 52203651 "Job Applicant Languages"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Job Applicant Languages";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Profile No"; Rec."Profile No")
                {
                    Applicationarea = all;
                }
                field(Language; rec.Language)
                {
                    Applicationarea = all;
                }
                field(Read; rec.Read)
                {
                    Applicationarea = all;
                }
                field(Write; rec.Write)
                {
                    Applicationarea = all;
                }
                field(Speak; rec.Speak)
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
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

