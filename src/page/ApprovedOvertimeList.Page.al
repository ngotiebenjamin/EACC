page 52203449 "Approved Overtime List"
{
    CardPageID = "Overtime Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Overtime Application";
    SourceTableView = WHERE(Status = FILTER(Approved | Converted));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    ApplicationArea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = all;
                }
                field("Start Time"; Rec."Start Time")
                {
                    ApplicationArea = all;
                }
                field("End Time"; Rec."End Time")
                {
                    ApplicationArea = all;
                }
                field(Date; Rec.Date)
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }
}

