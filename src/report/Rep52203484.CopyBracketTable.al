report 52203484 "Copy Bracket Table"
{
    Caption = 'Copy Bracket Table';
    ProcessingOnly = true;
    dataset
    {
        dataitem(BracketTable; "Bracket Table")
        {
            trigger OnAfterGetRecord()
            begin
                if NewBracketTable = '' then
                    error('Please enter the new Bracket Table Code.');
                    BracketTablec.Init();
                    BracketTablec.Copy(BracketTable);
                    BracketTablec."Table Code" := NewBracketTable;
                    BracketTablec.Insert(true);
                BracketLines.Reset();
                BracketLines.SetRange("Table Code", "Table Code");
                if BracketLines.FindSet() then begin
                    repeat
                    BracketLinesb.Init();
                    BracketLinesb.Copy(BracketLines);
                    BracketLinesb."Table Code" := NewBracketTable;
                    BracketLinesb.Insert(true);
                    until BracketLines.Next() = 0;
                end;
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
               
                    field(NewBracketTable; NewBracketTable)
                {
                    ApplicationArea = All;
                    ToolTip = 'Enter the new Bracket Table Code.';
                }
                
            }
        }
    }
    var
    NewBracketTable: Code[10];
        BracketTableb: Record "Bracket Table";
         BracketTablec: Record "Bracket Table";
        BracketLines: Record "Bracket Lines";
        BracketLinesb: Record "Bracket Lines";
        TempRec: Record "Bracket Table" temporary;
}
