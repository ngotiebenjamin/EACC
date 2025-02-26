page 52203735 "New Employee Donors"
{
    Caption = 'New Employee Grants';
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "New Employee Donors";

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
                field("Grant Start Date"; Rec."Grant Start Date")
                {
                    Applicationarea = all;
                }
                field("Grant End Date"; Rec."Grant End Date")
                {
                    Applicationarea = all;
                }
                field(Percentage; Rec.Percentage)
                {
                    Applicationarea = all;
                }
                field("Grant Status"; Rec."Grant Status")
                {
                    Visible = isSoap;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Visible = isSoap;
                }
                field("Contract Code"; Rec."Contract Code")
                {
                    Visible = isSoap;
                }
                field("Change No"; Rec."Change No")
                {
                    Visible = isSoap;
                }
                field("Contract Line No"; Rec."Contract Line No")
                {
                    Visible = isSoap;
                }
                field("Line No"; Rec."Line No")
                {
                    Visible = isSoap;
                }
                 field("Future Grant";Rec."Future Grant")
                {
                    ApplicationArea = All;
                }
                field("Contract Grant End Date"; Rec."Contract Grant End Date")
                {
                    Applicationarea = all;
                }
                field("Contract Grant Start Date"; Rec."Contract Grant Start Date")
                {
                    Applicationarea = all;
                }
               
            }
        }
    }

    actions
    {
    }
    var
        isSoap: Boolean;

    trigger OnOpenPage()
    begin
        isSoap := (GuiAllowed = false);
    end;
    
}


