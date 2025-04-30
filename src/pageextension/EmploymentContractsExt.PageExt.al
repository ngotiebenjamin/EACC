pageextension 52203429 "Employment Contracts Ext" extends "Employment Contracts"
{
    layout
    {
        // Add changes to page layout here
        addafter(Description)
        {
            field("Notice Period"; Rec."Notice Period")
            {
                ApplicationArea = all;
            }
            field("Contract Type"; Rec."Contract Type")
            {
                ApplicationArea = all;
            }
            field("Contract Period"; Rec."Contract Period")
            {
                ApplicationArea = all;
            }
            field("Leave Allowance"; Rec."Leave Allowance")
            {
                ApplicationArea = all;
            }
            field(Gratuity; Rec.Gratuity)
            {
                ApplicationArea = all;
            }
            field(Medical; Rec.Medical)
            {
                ApplicationArea = all;
            }
            field("Probation period"; Rec."Probation period")
            {
                ApplicationArea = all;
            }
            field("Half Way Gratuity";Rec."Half Way Gratuity")
            {
                ApplicationArea = All;
            }
        }
    }
}