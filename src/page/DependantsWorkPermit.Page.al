page 52203500 "Dependants Work Permit"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Dependants Work Permit";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Dependant Name"; Rec."Dependant Name")
                {
                    Editable = false;
                }
                field(Nationality; Rec.Nationality)
                {
                    Applicationarea = all;
                }
                field("Permit No"; Rec."Permit No")
                {
                    Applicationarea = all;
                }
                field("File No"; Rec."File No")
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
                field("Date of Issue"; Rec."Date of Issue")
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
                field(Status; Rec.Status)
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

