pageextension 52203424 "Dimension Values Ext" extends "Dimension Values"
{
    layout
    {
        // Add changes to page layout here
        addafter(Name)
        {
            field("Global Dimension No."; Rec."Global Dimension No.") { ApplicationArea = all; }
            field(Establishment; Rec.Establishment) { ApplicationArea = all; }
            field("Headed By"; Rec."Headed By")
            {
                ApplicationArea = all;
                TableRelation = Employee."No." WHERE("Employee Status" = const(Active));
            }
            field("Headed By Name"; Rec."Headed By Name")
            {
                ApplicationArea = all;
            }
            field("Max No. of Employees"; Rec."Max No. of Employees")
            {
                ApplicationArea = all;
            }
            field("Minimum No. of Employees"; Rec."Minimum No. of Employees")
            {
                ApplicationArea = all;
            }
            field("Cust Dimension Code"; Rec."Dimension Code") { ApplicationArea = all; }

            field("Dimension 1 Link Code"; Rec."Dimension 1 Link Code")
            {
                Visible = Dim1Visible;
                ApplicationArea = all;
            }
            field("Dimension 2 Link Code"; Rec."Dimension 2 Link Code")
            {
                Visible = Dim2Visible;
                ApplicationArea = all;
            }
            field("Dimension 3 Link Code"; Rec."Dimension 3 Link Code")
            {
                Visible = Dim3Visible;
                ApplicationArea = all;
            }
            field("Dimension 4 Link Code"; Rec."Dimension 4 Link Code")
            {
                Visible = Dim4Visible;
                ApplicationArea = all;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        IanControlAppearance
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        IanControlAppearance
    end;

    var
        Dim1Visible: Boolean;
        Dim2Visible: Boolean;
        Dim3Visible: Boolean;
        Dim4Visible: Boolean;
        Dimension: Record Dimension;

    local procedure IanControlAppearance()
    begin
        if Rec."Global Dimension No." = 2 then
            Dim1Visible := true
        else
            Dim1Visible := false;

        if Rec."Global Dimension No." = 3 then
            Dim2Visible := true
        else
            Dim2Visible := false;


        if Rec."Global Dimension No." = 4 then
            Dim3Visible := true
        else
            Dim3Visible := false;

        if Rec."Global Dimension No." = 5 then
            Dim4Visible := true
        else
            Dim4Visible := false;
    end;

}