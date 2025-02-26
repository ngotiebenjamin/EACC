page 52203529 "Employee Donors"
{
    Caption = 'Employee Grants';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Donors";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Grant Code"; Rec."Donor Code")
                {
                    Applicationarea = all;
                }
                field("Grant Name"; Rec."Donor Name")
                {
                    Applicationarea = all;
                }
                field("Grant Activity"; Rec."Grant Activity")
                {
                    Applicationarea = all;
                }
                field("Grant Type"; Rec."Grant Type")
                {
                    Applicationarea = all;
                }
                field(Percentage; Rec.Percentage)
                {
                    Applicationarea = all;
                }
                field("Grant Start Date"; Rec."Grant Start Date")
                {
                    Applicationarea = all;
                }
                field("Grant End Date"; Rec."Grant End Date")
                {
                    Applicationarea = all;
                }
                field("Grant Status"; Rec."Grant Status")
                {
                    Applicationarea = all;
                }
                field("Contract Line No"; Rec."Contract Line No")
                {
                    Applicationarea = all;
                }
                field("System Inserted"; Rec."System Inserted")
                {
                    Applicationarea = all;
                }
                field("Contract Code"; Rec."Contract Code")
                {
                    Applicationarea = all;
                }
                field("Future Grant";Rec."Future Grant")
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

