page 52203506 "Donor Allocation Details"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Donor Allocation Details";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No."; Rec."Line No.")
                {
                    Applicationarea = all;
                }
                field("Contract Line No"; Rec."Contract Line No")
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field(Donor; Rec.Donor)
                {
                    Applicationarea = all;
                }
                field("End Date of grant"; Rec."End Date of grant")
                {
                    Applicationarea = all;
                }
                field("Donor Name"; Rec."Donor Name")
                {
                    Applicationarea = all;
                }
                field(Percentage; rec.Percentage)
                {
                    Applicationarea = all;
                }
                field("Current Donor Details"; Rec."Current Donor Details")
                {
                    Applicationarea = all;
                }
                field("effective date"; Rec."effective date")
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

