page 52203497 "Bracket Tables"
{
   ApplicationArea = All;
    Caption = 'Bracket Tables';
    PageType = List;
    Editable = false;
    SourceTable = "Bracket Table";
    CardPageId = "Bracket Table";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Table Code"; Rec."Table Code")
                {
                    ToolTip = 'Specifies the value of the Table Code field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Base; Rec.Base)
                {
                    ToolTip = 'Specifies the value of the Base field.', Comment = '%';
                    ApplicationArea = All;
                }
            }
        }
    }
    actions{
        area(processing)
        {
            action(Copy)
            {
                ApplicationArea = All;
                Caption = 'Copy';
                Image = Select;
                trigger OnAction()
                var
                    CopyBraketTable: Report "Copy Bracket Table";
                    BracketTable: Record "Bracket Table";
                begin
                    BracketTable.Reset();
                    BracketTable.SetRange("Table Code",Rec."Table Code");
                    Report.Run(Report::"Copy Bracket Table",true,false,BracketTable);
                end;
            }
        }
    }
}
