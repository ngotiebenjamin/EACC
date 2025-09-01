page 52204005 "Appraisal Dimension Values"
{
    ApplicationArea = All;
    Caption = 'Appraisal Dimension Values';
    PageType = ListPart;
     DataCaptionFields = "Dimension Code";
    DelayedInsert = true;
    SourceTable = "Dimension Value";
    SourceTableView = sorting(Code, "Global Dimension No.") where(Blocked = const(false));

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                IndentationColumn = NameIndent;
                IndentationControls = Name;
                ShowCaption = false;
                field("Dimension Code"; Rec."Dimension Code")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field("Code"; Rec.Code)
                {
                    ApplicationArea = Dimensions;
                    Style = Strong;
                    StyleExpr = Emphasize;
                    ToolTip = 'Specifies the code for the dimension value.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = Dimensions;
                    Style = Strong;
                    StyleExpr = Emphasize;
                    ToolTip = 'Specifies a descriptive name for the dimension value.';
                }
                field("Global Dimension No."; Rec."Global Dimension No.")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = Dimensions;
                    ToolTip = 'Specifies that the related record is blocked from being posted in transactions, for example a customer that is declared insolvent or an item that is placed in quarantine.';
                }
               
            }
        }

    }

    actions
    {
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
              action("Key Result Areas")
                {
                    ApplicationArea = All;
                    Caption = 'Key Result Areas';
                    Image = CheckList;
                    RunObject = page "KRA List";
                    RunPageLink = "Appraisal Calendar" = field("Appraisal Calendar"),"Global Dimension 1 Code"=field(Code);
                }
                action(Departments)
                {
                    ApplicationArea = All;
                    Caption = 'Departments';
                    Image = MapDimensions;
                    RunObject = page "Departments";
                    RunPageLink = "Global Dimension No." =const(2),"Dimension 1 Link Code" = field(Code), Blocked = const(false),"Appraisal Calendar" = field("Appraisal Calendar");
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        NameIndent := 0;
        FormatLine;

        IanControlAppearance
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        IanControlAppearance
    end;

    trigger OnOpenPage()
    var
        DimensionCode: Code[20];
    begin
        if Rec.GetFilter("Dimension Code") <> '' then
            DimensionCode := Rec.GetRangeMin("Dimension Code");
        if DimensionCode <> '' then begin
            Rec.FilterGroup(2);
            Rec.SetRange("Dimension Code", DimensionCode);
            Rec.FilterGroup(0);
        end;

        IanControlAppearance
    end;

    var
        Emphasize: Boolean;
        NameIndent: Integer;
        Dim1Visible: Boolean;
        Dim2Visible: Boolean;
        Dim3Visible: Boolean;
        Dim4Visible: Boolean;
        Dimension: Record Dimension;

    local procedure FormatLine()
    begin
        Emphasize := Rec."Dimension Value Type" <> Rec."Dimension Value Type"::Standard;
        NameIndent := Rec.Indentation;
    end;

    local procedure IanControlAppearance()
    begin
        if Rec."Global Dimension No." = 2 then
            Dim1Visible := true
        else
            Dim1Visible := true;

        if Rec."Global Dimension No." = 3 then
            Dim2Visible := true
        else
            Dim2Visible := true;


        if Rec."Global Dimension No." = 4 then
            Dim3Visible := true
        else
            Dim3Visible := true;

        if Rec."Global Dimension No." = 5 then
            Dim4Visible := true
        else
            Dim4Visible := true;
    end;
}

