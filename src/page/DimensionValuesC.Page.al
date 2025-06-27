page 52203501 "Dimension Values C"
{
    Caption = 'Dimension Values';
    DeleteAllowed = false;
    DataCaptionFields = "Dimension Code";
    DelayedInsert = true;
    PageType = listpart;
    UsageCategory = Lists;
    Applicationarea = all;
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
                field("Headed By";Rec."Headed By")
                {
                    ApplicationArea = Dimensions;
                    ToolTip = 'Specifies the employee who is responsible for the dimension value.';
                }
                field("Headed By Name"; Rec."Headed By Name")
                {
                    Caption ='Name';
                    ApplicationArea = Dimensions;
                    ToolTip = 'Specifies the name of the employee who is responsible for the dimension value.';
                }
                field(Establishment;Rec.Establishment)
                {
                    ApplicationArea = Dimensions;
                    ToolTip = 'Specifies the establishment that is responsible for the dimension value.';
                }
                field("Max No. of Employees";Rec."Max No. of Employees")
                {
                    Visible =false;
                    ApplicationArea = Dimensions;
                    ToolTip = 'Specifies the maximum number of employees that can be assigned to the dimension value.';
                }
                field("Minimum No. of Employees";Rec."Minimum No. of Employees")
                {
                    Visible =false;
                    ApplicationArea = Dimensions;
                    ToolTip = 'Specifies the minimum number of employees that must be assigned to the dimension value.';
                }
                field("Global Dimension No."; Rec."Global Dimension No.")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field("Dimension Value Type"; Rec."Dimension Value Type")
                {
                    ApplicationArea = Dimensions;
                    ToolTip = 'Specifies the purpose of the dimension value.';
                }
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
                    Visible = false;
                    ApplicationArea = all;
                }
                field("Dimension 4 Link Code"; Rec."Dimension 4 Link Code")
                {
                    Visible = false;
                    ApplicationArea = all;
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = Dimensions;
                    ToolTip = 'Specifies that the related record is blocked from being posted in transactions, for example a customer that is declared insolvent or an item that is placed in quarantine.';
                }
                field(Totaling; Rec.Totaling)
                {
                    ApplicationArea = Dimensions;
                    ToolTip = 'Specifies an account interval or a list of account numbers. The entries of the account will be totaled to give a total balance. How entries are totaled depends on the value in the Account Type field.';
                    Visible = false;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        DimVal: Record "Dimension Value";
                        DimValList: Page "Dimension Value List";
                    begin
                        DimVal := Rec;
                        DimVal.SetRange("Dimension Code", Rec."Dimension Code");
                        DimValList.SetTableView(DimVal);
                        DimValList.LookupMode := true;
                        if DimValList.RunModal = ACTION::LookupOK then begin
                            DimValList.GetRecord(DimVal);
                            Text := DimVal.Code;
                            exit(true);
                        end;
                        exit(false);
                    end;
                }
                field("Consolidation Code"; Rec."Consolidation Code")
                {
                    ApplicationArea = Dimensions;
                    ToolTip = 'Specifies the code that is used for consolidation.';
                    Visible = false;
                }
                field("Map-to IC Dimension Value Code"; Rec."Map-to IC Dimension Value Code")
                {
                    ApplicationArea = Dimensions;
                    ToolTip = 'Specifies which intercompany dimension value corresponds to the dimension value on the line.';
                    Visible = false;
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
                action("Income/Deduction Configuration")
                {
                    ApplicationArea = Dimensions;
                    Caption = 'Income/Deduction Configuration';
                    Image = Payment;
                    ToolTip = 'Open the Income/Deduction Configuration page to configure income and deduction codes for this dimension value.';
                    trigger OnAction()
                    var
                    IncomeDeductionConfiguarion: Page "Dimension Income Configuration" ;
                    RecIncomeDeductionConfiguarion: Record "Dimension Income Configuration";
                    begin
                         RecIncomeDeductionConfiguarion.Reset();
                            RecIncomeDeductionConfiguarion.SetRange("Dimension Code", Rec."Dimension Code");
                        RecIncomeDeductionConfiguarion.SetRange("Dimension Value", Rec.Code);
                        IncomeDeductionConfiguarion.SetTableView(RecIncomeDeductionConfiguarion);
                        IncomeDeductionConfiguarion.RunModal();
                    end;
                    // RunObject = page "Income/Deduction Configuration";
                    // RunPageLink= "Dimension Code" = field("Dimension Code"), "Dimension Value" = field(Code);
                }
                action("Indent Dimension Values")
                {
                    Visible = false;
                    ApplicationArea = Dimensions;
                    Caption = 'Indent Dimension Values';
                    Image = Indent;
                    RunObject = Codeunit "Dimension Value-Indent";
                    RunPageOnRec = true;
                    ToolTip = 'Indent dimension values between a Begin-Total and the matching End-Total one level to make the list easier to read.';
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

