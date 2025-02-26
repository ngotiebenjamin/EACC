page 52203540 "Employee Induction List Quiz"
{
    CardPageID = "Employee Induction Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Induction Header";
    SourceTableView = WHERE(Nature = CONST(Individual),
                            Status = CONST(Closed),
                            "Overall Status" = CONST(Questions));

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
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Approval Status"; Rec."Approval Status")
                {
                    Applicationarea = all;
                }
                field("Approver Name"; Rec."Approver Name")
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

