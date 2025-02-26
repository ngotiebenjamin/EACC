page 52203502 "Disciplinary Case List"
{
    CardPageID = "Disciplinary Case Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Disciplinary Case Header";
    SourceTableView = WHERE(Status = CONST(New),
                            Type = CONST(Disciplinary));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; Rec.No)
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Applicationarea = all;
                }
                field("Status"; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Name of Offender"; Rec."Name of Offender")
                {
                    Applicationarea = all;
                }
                field("Type of Offense"; Rec."Type of Offense")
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

