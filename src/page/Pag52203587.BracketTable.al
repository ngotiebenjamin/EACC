page 52203587 "Bracket Table"
{
   ApplicationArea = All;
    Caption = 'Bracket Table';
    PageType = Card;
    SourceTable = "Bracket Table";
    
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                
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
              part(Control13; "Bracket Lines")
            {
                ApplicationArea = All;
                UpdatePropagation = Both;
                SubPageLink = "Table Code" = FIELD("Table Code");
            }
        }
    }
}
