page 52203801 "Qualification Criteria"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Qualification Criteria";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Criteria; rec.Criteria)
                {
                    Applicationarea = all;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Applicationarea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    Applicationarea = all;
                }
                field(Gender; rec.Gender)
                {
                    Applicationarea = all;
                }
                field("Period in years"; Rec."Period in years")
                {
                    Applicationarea = all;
                }
                field("Prefered Sector"; Rec."Prefered Sector")
                {
                    Applicationarea = all;
                }
                field(Level; Rec.Level)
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

