page 52203507 "Donor Details"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "C.Donor Allocation Details";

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
                field("Employee Name"; Rec."Employee Name")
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
                field("Change No"; Rec."Change No")
                {
                    Applicationarea = all;
                }
                field("C. Line No"; Rec."C. Line No")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        DetailsEditable := false;
        if Rec."Current Donor Details" then
            DetailsEditable := false
        else
            DetailsEditable := true;
    end;

    trigger OnAfterGetRecord()
    begin
        DetailsEditable := false;
        if Rec."Current Donor Details" then
            DetailsEditable := false
        else
            DetailsEditable := true;
    end;

    var
        DetailsEditable: Boolean;
}

