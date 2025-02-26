page 52203578 "Grant List"
{
    Caption = 'Grant List';
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Donor List";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Donor Code"; Rec."Donor Code")
                {
                    Applicationarea = all;
                }
                field("Donor Name"; Rec."Donor Name")
                {
                    Applicationarea = all;
                }
                field(Status; rec.Status)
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
                field("Grant Start Date"; Rec."Grant Start Date")
                {
                    Applicationarea = all;
                }
                field("Grant End Date"; Rec."Grant End Date")
                {
                    Applicationarea = all;
                }
                field("Principal Investigator"; Rec."Principal Investigator")
                {
                    Applicationarea = all;
                }
                field("Grant Accountant"; Rec."Grant Accountant")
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

