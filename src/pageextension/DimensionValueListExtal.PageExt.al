pageextension 52203423 "DimensionValueListExt.al" extends "Dimension Value List"
{
    layout
    {
        addafter("Dimension Value Type")
        {
            field("Dimension Code"; Rec."Dimension Code") { ApplicationArea = all; }
        }
    }
}
