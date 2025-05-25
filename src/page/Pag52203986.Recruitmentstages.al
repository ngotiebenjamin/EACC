page 52203986 "Recruitment stages"
{
    ApplicationArea = All;
    Caption = 'Recruitment stages';
    PageType = List;
    SourceTable = "Recruitment Stage";
   
    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                field("Recruitement Stage"; Rec."Recruitement Stage")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Initial Stage"; Rec."Initial Stage")
                {
                    ApplicationArea = All;
                }
                field(Sequence; Rec.Sequence)
                {
                    ApplicationArea = All;
                }
                field("Final Stage"; Rec."Final Stage")
                {
                    ApplicationArea = All;
                }
                field("Is Interview"; Rec."Is Interview")
                {
                    ApplicationArea = All;
                }
                field("Is Shortlisting"; Rec."Is Shortlisting")
                {
                    ApplicationArea = All;
                }
                field("Failed Response Templates"; Rec."Failed Response Templates")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Passed Response Templates"; Rec."Passed Response Templates")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

