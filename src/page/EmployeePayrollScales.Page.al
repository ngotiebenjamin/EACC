page 52203553 "Employee Payroll Scales"
{
    CardPageID = "Salary Scale Card";
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Payroll Scales";
    SourceTableView = SORTING(Sequence)
                      ORDER(Ascending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Scale; Rec.Scale)
                {
                    Applicationarea = all;
                }
                field(Sequence; Rec.Sequence)
                {
                    Applicationarea = all;
                }
                field("Notice Period"; Rec."Notice Period")
                {
                    Applicationarea = all;
                }
                field("Probation Notice Period"; Rec."Probation Notice Period")
                {
                    Applicationarea = all;
                }
                field("Leave Allowance Amount"; Rec."Leave Allowance Amount")
                {
                    Applicationarea = all;
                }
                field("Inpatient Ward Entitlement"; Rec."Inpatient Ward Entitlement")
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
            action("Income & Deduction Configuartion")
            {
                Image = Column;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Income/Deduction Configuration";

                RunPageLink = Scale = FIELD(Scale)
                              //,"Employee Posting group" = FIELD("Employee Posting group")
                              ;
            }
            action("Per Diem Configuartion")
            {
                Image = Column;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Per Diem Scales";
                RunPageLink = "Job Group" = FIELD(Scale);
                Visible = false;
            }
        }
    }
}

