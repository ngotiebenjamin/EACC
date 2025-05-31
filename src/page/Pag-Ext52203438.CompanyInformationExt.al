pageextension 52203438 "Company Information Ext" extends "Company Information"
{
    layout{
        addafter(Name)
        {
            field(Abbreviation;Rec.Abbreviation)
            {
                ApplicationArea = All;
                ToolTip = 'Abbreviation of the company name.';
            }
        }
        addbefore("Phone No.2")
        {
            field("Telephone No."; Rec."Telephone No.")
            {
                ApplicationArea = All;
                ToolTip = 'Telephone No.';
            }
        }
        addlast(General)
        {
            field(Motto;Rec.Motto)
            {
                ApplicationArea = All;
            }
            field("Company Watermark"; Rec."Company Watermark")
            {
                ApplicationArea = All;
            }
            field(Mission;Rec.Mission)
            {
                MultiLine = true;
                ApplicationArea = All;
            }
            field(Vision;Rec.Vision)
            {
                MultiLine = true;
                ApplicationArea = All;
            }
        }
    }
}
