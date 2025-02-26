page 52203564 "Employee Work Permits"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Work Permits";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Permit No"; Rec."Permit No")
                {
                    Applicationarea = all;
                }
                field("Date of Issue"; Rec."Date of Issue")
                {
                    Applicationarea = all;
                }
                field("Effective Date"; Rec."Effective Date")
                {
                    Applicationarea = all;
                }
                field("Expiry Date"; Rec."Expiry Date")
                {
                    Applicationarea = all;
                }
                field("Renewal Date"; Rec."Renewal Date")
                {
                    Applicationarea = all;
                }
                field("Permit Type"; Rec."Permit Type")
                {
                    Applicationarea = all;
                }
                field("Passport Number"; Rec."Passport Number")
                {
                    Applicationarea = all;
                }
                field("File Number"; Rec."File Number")
                {
                    Applicationarea = all;
                }
                field("Permit Status"; Rec."Permit Status")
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

