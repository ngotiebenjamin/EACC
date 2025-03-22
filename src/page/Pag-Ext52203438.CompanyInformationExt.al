pageextension 52203438 "Company Information Ext" extends "Company Information"
{
    layout{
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
        }
    }
}
